class ResourceExportFile < ApplicationRecord
  include Statesman::Adapters::ActiveRecordQueries[
    transition_class: ResourceExportFileTransition,
    initial_state: ResourceExportFileStateMachine.initial_state
  ]
  include ExportFile

  has_one_attached :attachment

  has_many :resource_export_file_transitions, autosave: false, dependent: :destroy

  def state_machine
    ResourceExportFileStateMachine.new(self, transition_class: ResourceExportFileTransition)
  end

  delegate :can_transition_to?, :transition_to!, :transition_to, :current_state,
    to: :state_machine

  def export!
    transition_to!(:started)
    # 全件を一時ファイルに書き出してから添付し、エクスポート結果をメモリに展開しないようにする
    Tempfile.create([ "resource_export", ".txt" ]) do |tempfile|
      tempfile.close
      Manifestation.export_to_tsv_file(tempfile.path, user: user)
      # attach(io:) はコミット後にアップロードされ、その時点では一時ファイルが削除されている
      # 可能性があるため、ここでアップロードを完了させてから添付する
      blob = File.open(tempfile.path, "rb") do |file|
        ActiveStorage::Blob.create_and_upload!(io: file, filename: "resource_export.txt", content_type: "text/plain")
      end
      attachment.attach(blob)
    end
    save!
    transition_to!(:completed)
    mailer = ResourceExportMailer.completed(self)
    send_message(mailer)
  rescue StandardError => e
    transition_to!(:failed)
    mailer = ResourceExportMailer.failed(self)
    send_message(mailer)
    raise e
  end
end

# ## Schema Information
#
# Table name: `resource_export_files`
#
# ### Columns
#
# Name               | Type               | Attributes
# ------------------ | ------------------ | ---------------------------
# **`id`**           | `bigint`           | `not null, primary key`
# **`executed_at`**  | `datetime`         |
# **`created_at`**   | `datetime`         | `not null`
# **`updated_at`**   | `datetime`         | `not null`
# **`user_id`**      | `bigint`           | `not null`
#
# ### Foreign Keys
#
# * `fk_rails_...`:
#     * **`user_id => users.id`**
#

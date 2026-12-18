import * as core from '@actions/core'
import {Inputs, NoFileOptions} from './constants'
import {UploadInputs} from './upload-inputs'

/**
 * Helper to get all the inputs for the action
 */
export function getInputs(): UploadInputs {
  const name = core.getInput(Inputs.FileName)
  const path = core.getInput(Inputs.Path, {required: true})

  const ifNoFilesFound = core.getInput('fail_on_unmatched_files') === 'true'
    ? NoFileOptions.error
    : NoFileOptions.warn

  const inputs: UploadInputs = {
    artifactName: name,
    searchPath: path,
    ifNoFilesFound,
    retentionDays: 0,
  }


  return inputs
}

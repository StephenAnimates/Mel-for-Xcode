//
//  SourceEditorCommand.swift
//  MelXcode
//
//  Created by Stephen Studyvin on 23/12/2024.
//

import Foundation
import XcodeKit

class SourceEditorCommand: NSObject, XCSourceEditorCommand {
    
    func perform(with invocation: XCSourceEditorCommandInvocation, completionHandler: @escaping (Error?) -> Void ) -> Void {
        // Implement your command here, invoking the completion handler when done. Pass it nil on success, and an NSError on failure.
        setUp()
        
        print("MelXcode: \(invocation.description)")
        print("MelXcode: \(invocation.commandIdentifier)")
        
        guard let commandDetails = CommandDetails.getDetails(from: invocation) else {
            completionHandler(CustomError.networkError)
            return
        }
        
        runCommand(command: commandDetails,
                   completionHandler: completionHandler)
    }
    
}

//
//  Extension.swift
//  Appetizer
//
//  Created by Omar Mendivil on 4/11/25.
//

import Foundation
import RegexBuilder

extension String {
    
    var isValidEmail: Bool {
            let emailFormat = Regex {
            OneOrMore {
                CharacterClass(
                    .anyOf("._%+-"),
                    ("A"..."Z"),
                    ("0"..."9"),
                    ("a"..."z")
                )
            }
            "@"
            OneOrMore {
                CharacterClass(
                    .anyOf("-"),
                    ("A"..."Z"),
                    ("a"..."z"),
                    ("0"..."9")
                )
            }
    
            "."
            Repeat(2...64) {
                CharacterClass(
                    ("A"..."Z"),
                    ("a"..."z")
                )
            }
        }
   
        return self.wholeMatch(of: emailFormat) != nil
    }
}

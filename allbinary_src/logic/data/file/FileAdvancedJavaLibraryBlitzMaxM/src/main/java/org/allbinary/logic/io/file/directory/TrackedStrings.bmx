' Generated Code Do Not Modify
' package org.allbinary.logic.io.file.directory
' juses

Type TrackedStrings Extends JObject
    Field TARGET_PATH_WINDOWS:String
    Field TARGET_PATH_UNIX:String
    Field HTML_TEMP:String
    Field APPLICATION:String
    Field APP:String
    Field GIT_COMMAND:String
    Field CHANGE_DIRECTORY_OPTION:String
    Field LIST_FILES_COMMAND:String
    Field ERROR_UNMATCH_OPTION:String
    Field PATHSPEC_SEPARATOR:String
    Field SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TrackedStrings()
        Self.TARGET_PATH_WINDOWS = "\target\"
        Self.TARGET_PATH_UNIX = "/target/"
        Self.HTML_TEMP = "HTMLTemp"
        Self.APPLICATION = "Application"
        Self.APP = "\app"
        Self.GIT_COMMAND = "git"
        Self.CHANGE_DIRECTORY_OPTION = "-C"
        Self.LIST_FILES_COMMAND = "ls-files"
        Self.ERROR_UNMATCH_OPTION = "--error-unmatch"
        Self.PATHSPEC_SEPARATOR = "--"
        Self.SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE = "-z"
    End Method

    Method jinit_TrackedStrings:TrackedStrings()
        Self.jfields_TrackedStrings()
        Return Self
    End Method
End Type

Type TrackedStrings_S
    Global jinst:TrackedStrings_S
    Field instance:TrackedStrings

    Function jc:TrackedStrings_S()
        If jinst = Null Then
            jinst = New TrackedStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TrackedStrings.jinit_TrackedStrings()
    End Method
    

    Function getInstance:TrackedStrings()
        Return TrackedStrings_S.jc().instance
    End Function
End Type


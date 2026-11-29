' Generated Code Do Not Modify
' package org.allbinary.logic.io.file
' juses

Type FileData Extends JObject
    Field NAME:String
    Field ISFILE:String
    Field ISDIRECTORY:String
    Field ISHIDDEN:String
    Field ISABSOLUTE:String
    Field ROOT_NAME:String
    Field PATH:String
    Field ABSOLUTE_PATH:String
    Field CANONICAL_PATH:String
    Field PARENT:String
    Field MINLEN:Int
    Field MAXLEN:Int
    Field MAXIMAGEFILESIZE:Int
    Field MINIMAGEFILESIZE:Int
    Field MAXDOWNLOADABLEFILESIZE:Int
    Field MINDOWNLOADABLEFILESIZE:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileData()
        Self.NAME = "FILE_NAME"
        Self.ISFILE = "FILE_ISFILE"
        Self.ISDIRECTORY = "FILE_ISDIRECTORY"
        Self.ISHIDDEN = "FILE_ISHIDDEN"
        Self.ISABSOLUTE = "FILE_ISABSOLUTE"
        Self.ROOT_NAME = "FILE_ROOT_NAME"
        Self.PATH = "FILE_PATH"
        Self.ABSOLUTE_PATH = "FILE_ABSOLUTE_PATH"
        Self.CANONICAL_PATH = "FILE_CANONICAL_PATH"
        Self.PARENT = "FILE_PARENT"
        Self.MINLEN = 1
        Self.MAXLEN = 120
        Self.MAXIMAGEFILESIZE = 1048576
        Self.MINIMAGEFILESIZE = 32
        Self.MAXDOWNLOADABLEFILESIZE = 1048576 * 20
        Self.MINDOWNLOADABLEFILESIZE = 1
    End Method
    

    Method jinit_FileData:FileData()
        Self.jfields_FileData()
        Return Self
    End Method
End Type

Type FileData_S
    Global jinst:FileData_S
    Field instance:FileData

    Function jc:FileData_S()
        If jinst = Null Then
            jinst = New FileData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileData.jinit_FileData()
    End Method
    

    Function getInstance:FileData()
        Return FileData_S.jc().instance
    End Function
End Type


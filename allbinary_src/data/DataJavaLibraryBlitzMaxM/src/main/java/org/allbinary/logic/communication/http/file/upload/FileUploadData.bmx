' Generated Code Do Not Modify
' package org.allbinary.logic.communication.http.file.upload
' juses

Type FileUploadData Extends JObject
    Field FILE:String
    Field UPLOAD_TO_FILE_PATH:String
    Field FILE_DATA:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileUploadData()
        Self.FILE = "download_file_permissions.xml"
        Self.UPLOAD_TO_FILE_PATH = "FILE_UPLOAD_UPLOAD_TO_FILE_PATH"
        Self.FILE_DATA = "FILE_UPLOAD_FILE_DATA"
    End Method

    Method jinit_FileUploadData:FileUploadData()
        Self.jfields_FileUploadData()
        Return Self
    End Method
End Type

Type FileUploadData_S
    Global jinst:FileUploadData_S
    Field instance:FileUploadData

    Function jc:FileUploadData_S()
        If jinst = Null Then
            jinst = New FileUploadData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileUploadData.jinit_FileUploadData()
    End Method
    

    Function getInstance:FileUploadData()
        Return FileUploadData_S.jc().instance
    End Function
End Type


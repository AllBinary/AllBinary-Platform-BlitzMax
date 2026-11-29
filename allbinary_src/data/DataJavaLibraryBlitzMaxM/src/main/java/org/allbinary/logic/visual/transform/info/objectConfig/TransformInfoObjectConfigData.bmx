' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.objectConfig
' juses CommonDataFileStrings

Type TransformInfoObjectConfigData Extends JObject
    Field NAME:String
    Field VARKEY:String
    Field UNCRYPTED_EXTENSION:String
    Field ENCRYPTED_EXTENSION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectConfigData()
        Self.NAME = "OBJECTCONFIG_NAME"
        Self.VARKEY = "$"
        Self.UNCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().UNCRYPTED_EXTENSION
        Self.ENCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().ENCRYPTED_EXTENSION
    End Method
    

    Method jinit_TransformInfoObjectConfigData:TransformInfoObjectConfigData()
        Self.jfields_TransformInfoObjectConfigData()
        Return Self
    End Method
End Type

Type TransformInfoObjectConfigData_S
    Global jinst:TransformInfoObjectConfigData_S
    Field instance:TransformInfoObjectConfigData

    Function jc:TransformInfoObjectConfigData_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectConfigData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoObjectConfigData.jinit_TransformInfoObjectConfigData()
    End Method
    

    Function getInstance:TransformInfoObjectConfigData()
        Return TransformInfoObjectConfigData_S.jc().instance
    End Function
End Type


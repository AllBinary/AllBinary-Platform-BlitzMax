' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.data
' juses CommonDataFileStrings

Type TransformInfoDataData Extends JObject
    Field UNCRYPTED_EXTENSION:String
    Field ENCRYPTED_EXTENSION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoDataData()
        Self.UNCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().UNCRYPTED_EXTENSION
        Self.ENCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().ENCRYPTED_EXTENSION
    End Method
    

    Method jinit_TransformInfoDataData:TransformInfoDataData()
        Self.jfields_TransformInfoDataData()
        Return Self
    End Method
End Type

Type TransformInfoDataData_S
    Global jinst:TransformInfoDataData_S
    Field instance:TransformInfoDataData

    Function jc:TransformInfoDataData_S()
        If jinst = Null Then
            jinst = New TransformInfoDataData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoDataData.jinit_TransformInfoDataData()
    End Method
    

    Function getInstance:TransformInfoDataData()
        Return TransformInfoDataData_S.jc().instance
    End Function
End Type


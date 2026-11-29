' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info.viewObject
' juses

Type TransformInfoObjectData Extends JObject
    Field UNCRYPTED_EXTENSION:String
    Field ENCRYPTED_EXTENSION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoObjectData()
        Self.UNCRYPTED_EXTENSION = "class"
        Self.ENCRYPTED_EXTENSION = "abw"
    End Method
    

    Method jinit_TransformInfoObjectData:TransformInfoObjectData()
        Self.jfields_TransformInfoObjectData()
        Return Self
    End Method
End Type

Type TransformInfoObjectData_S
    Global jinst:TransformInfoObjectData_S
    Field instance:TransformInfoObjectData

    Function jc:TransformInfoObjectData_S()
        If jinst = Null Then
            jinst = New TransformInfoObjectData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoObjectData.jinit_TransformInfoObjectData()
    End Method
    

    Function getInstance:TransformInfoObjectData()
        Return TransformInfoObjectData_S.jc().instance
    End Function
End Type


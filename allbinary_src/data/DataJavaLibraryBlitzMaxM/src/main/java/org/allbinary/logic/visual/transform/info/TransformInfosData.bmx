' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses

Type TransformInfosData Extends JObject
    Field NAME:String
    Field GROUP:String
    Field ALL:String
    Field PREVIEW:String
    Field SMALL_PREVIEW:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfosData()
        Self.NAME = "TRANSFORM_INFOS_NAME"
        Self.GROUP = "TRANSFORM_INFOS_GROUP"
        Self.ALL = "TRANSFORM_INFOS_ALL"
        Self.PREVIEW = "TRANSFORM_INFOS_PREVIEW"
        Self.SMALL_PREVIEW = "TRANSFORM_INFOS_SMALL_PREVIEW"
    End Method
    

    Method jinit_TransformInfosData:TransformInfosData()
        Self.jfields_TransformInfosData()
        Return Self
    End Method
End Type

Type TransformInfosData_S
    Global jinst:TransformInfosData_S
    Field instance:TransformInfosData

    Function jc:TransformInfosData_S()
        If jinst = Null Then
            jinst = New TransformInfosData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfosData.jinit_TransformInfosData()
    End Method
    

    Function getInstance:TransformInfosData()
        Return TransformInfosData_S.jc().instance
    End Function
End Type


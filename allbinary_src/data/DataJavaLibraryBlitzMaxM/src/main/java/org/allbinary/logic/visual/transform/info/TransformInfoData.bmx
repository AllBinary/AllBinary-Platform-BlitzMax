' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses

Type TransformInfoData Extends JObject
    Field PARENT:String
    Field MAPPED:String
    Field NAME:String
    Field DESCRIPTION:String
    Field CATEGORY:String
    Field OBJECTFILENAME:String
    Field OBJECT_:String
    Field OBJECTCONFIGFILENAME:String
    Field OBJECTCONFIG:String
    Field TEMPLATEFILENAME:String
    Field TEMPLATE:String
    Field DATAFILENAME:String
    Field DATA:String
    Field LABEL:String
    Field OWNER:String
    Field PARTIAL:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoData()
        Self.PARENT = "TRANSFORM_INFO_PARENT"
        Self.MAPPED = "TRANSFORM_INFO_MAPPED"
        Self.NAME = "TRANSFORM_INFO_NAME"
        Self.DESCRIPTION = "TRANSFORM_INFO_DESCRIPTION"
        Self.CATEGORY = "TRANSFORM_INFO_CATEGORY"
        Self.OBJECTFILENAME = "TRANSFORM_INFO_OBJECTFILENAME"
        Self.OBJECT_ = "TRANSFORM_INFO_OBJECT"
        Self.OBJECTCONFIGFILENAME = "TRANSFORM_INFO_OBJECTCONFIGFILENAME"
        Self.OBJECTCONFIG = "TRANSFORM_INFO_OBJECTCONFIG"
        Self.TEMPLATEFILENAME = "TRANSFORM_INFO_TEMPLATEFILENAME"
        Self.TEMPLATE = "TRANSFORM_INFO_TEMPLATE"
        Self.DATAFILENAME = "TRANSFORM_INFO_DATAFILENAME"
        Self.DATA = "TRANSFORM_INFO_DATA"
        Self.LABEL = "TRANSFORM_INFO_LABEL"
        Self.OWNER = "OWNER_" + Self.NAME
        Self.PARTIAL = "PARTIAL_" + Self.NAME
    End Method
    

    Method jinit_TransformInfoData:TransformInfoData()
        Self.jfields_TransformInfoData()
        Return Self
    End Method
End Type

Type TransformInfoData_S
    Global jinst:TransformInfoData_S
    Field instance:TransformInfoData

    Function jc:TransformInfoData_S()
        If jinst = Null Then
            jinst = New TransformInfoData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformInfoData.jinit_TransformInfoData()
    End Method
    

    Function getInstance:TransformInfoData()
        Return TransformInfoData_S.jc().instance
    End Function
End Type


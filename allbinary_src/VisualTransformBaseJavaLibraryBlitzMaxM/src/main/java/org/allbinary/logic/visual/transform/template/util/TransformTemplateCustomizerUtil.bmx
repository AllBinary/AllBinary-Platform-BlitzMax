' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.util
' juses LogUtil CommonStrings CommonSeps CustomizerTransformInfoData BodyData TitleData GLOBALS2 StringUtil StdUtil HashMap Replace LogConfigTypes LogConfigTypeFactory

Type TransformTemplateCustomizerUtil Extends JObject
    Field logUtil_t:LogUtil
    Field CUSTOMIZER_NAME_TransformTemplateCustomizerUtil:String
    Field BODY_VIEWNAMEKEY_TransformTemplateCustomizerUtil:String
    Field TITLE_VIEWNAMEKEY_TransformTemplateCustomizerUtil:String
    Field GLOBALS_NEW_TransformTemplateCustomizerUtil:String
    Field GLOBALS_INSERT_TransformTemplateCustomizerUtil:String
    Field GLOBALS_DELETE_TransformTemplateCustomizerUtil:String
    Field GLOBALS_EDIT_TransformTemplateCustomizerUtil:String
    Field GLOBALS_UPDATE_TransformTemplateCustomizerUtil:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformTemplateCustomizerUtil()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TransformTemplateCustomizerUtil:TransformTemplateCustomizerUtil()
        Self.jfields_TransformTemplateCustomizerUtil()
        Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
        Local SPACE:String = CommonSeps_S.getInstance().SPACE
        Self.CUSTOMIZER_NAME_TransformTemplateCustomizerUtil = SPACE + CustomizerTransformInfoData_S.jc().NAME
        Self.BODY_VIEWNAMEKEY_TransformTemplateCustomizerUtil = SPACE + BodyData_S.getInstance().VIEWNAMEKEY
        Self.TITLE_VIEWNAMEKEY_TransformTemplateCustomizerUtil = SPACE + TitleData_S.getInstance().VIEWNAMEKEY
        Self.GLOBALS_NEW_TransformTemplateCustomizerUtil = GLOBALS2_S.jc().NEW_ + SPACE
        Self.GLOBALS_INSERT_TransformTemplateCustomizerUtil = commonStrings_l.INSERT + SPACE
        Self.GLOBALS_DELETE_TransformTemplateCustomizerUtil = commonStrings_l.DELETE__u6 + SPACE
        Self.GLOBALS_EDIT_TransformTemplateCustomizerUtil = GLOBALS2_S.jc().EDIT + SPACE
        Self.GLOBALS_UPDATE_TransformTemplateCustomizerUtil = commonStrings_l.UPDATE + SPACE
        Return Self
    End Method
    

    Method getPageNameHack:String(viewName:String, storeName:String)
        Local SPACE:String = CommonSeps_S.getInstance().SPACE
        Local ONE_EMPTY_STRING_ARRAY:String[] = StringUtil_S.getInstance().ONE_EMPTY_STRING_ARRAY
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        hashMap_l.put([String(viewName + SPACE)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(storeName + SPACE)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.CUSTOMIZER_NAME_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.BODY_VIEWNAMEKEY_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.TITLE_VIEWNAMEKEY_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.GLOBALS_NEW_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.GLOBALS_INSERT_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.GLOBALS_DELETE_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.GLOBALS_EDIT_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        hashMap_l.put([String(Self.GLOBALS_UPDATE_TransformTemplateCustomizerUtil)], ONE_EMPTY_STRING_ARRAY)
        Local replace_l:Replace = Null
        Local rootViewName:String = replace_l.all(viewName)
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("RootViewName for ObjectConfig: " + rootViewName, Self, "getPageNameHack")
        End If
        Return rootViewName
    End Method
End Type

Type TransformTemplateCustomizerUtil_S
    Global jinst:TransformTemplateCustomizerUtil_S
    Field instance:TransformTemplateCustomizerUtil

    Function jc:TransformTemplateCustomizerUtil_S()
        If jinst = Null Then
            jinst = New TransformTemplateCustomizerUtil_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New TransformTemplateCustomizerUtil.jinit_TransformTemplateCustomizerUtil()
    End Method
    

    Function getInstance:TransformTemplateCustomizerUtil()
        Return TransformTemplateCustomizerUtil_S.jc().instance
    End Function
End Type


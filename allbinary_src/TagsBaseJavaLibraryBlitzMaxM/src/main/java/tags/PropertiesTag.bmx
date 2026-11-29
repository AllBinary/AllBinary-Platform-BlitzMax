' Generated Code Do Not Modify
' package tags
' juses CommandTag LogUtil HashMap LogConfigTypes LogConfigTypeFactory StdUtil

Type PropertiesTag Extends CommandTag
    Field logUtil_t:LogUtil
    Field propertiesHashMap_PropertiesTag:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PropertiesTag()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PropertiesTag:PropertiesTag()
        Self.jinit_CommandTag()
        Self.jfields_PropertiesTag()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.propertiesHashMap_PropertiesTag = StdUtil_S.getInstance().createHashMap()
        Return Self
    End Method
    

    Method getPropertiesHashMap:HashMap()
        Return Self.propertiesHashMap_PropertiesTag
    End Method
    

    Method doEndTag:Int()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF("Tag Ended", Self, "doEndTag")
        End If
        Self.propertiesHashMap_PropertiesTag = StdUtil_S.getInstance().createHashMap()
        Return CommandTag_S.jc().EVAL_PAGE
    End Method
End Type

Type PropertiesTag_S
    Global jinst:PropertiesTag_S

    Function jc:PropertiesTag_S()
        If jinst = Null Then
            jinst = New PropertiesTag_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


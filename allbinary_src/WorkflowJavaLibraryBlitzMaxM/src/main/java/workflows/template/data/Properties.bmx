' Generated Code Do Not Modify
' package workflows.template.data
' juses LogUtil CommonStrings HashMap LogConfigTypes LogConfigTypeFactory StdUtil TagSupport

Type Properties Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field propertiesHashMap_Properties:HashMap

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_Properties()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_Properties:Properties()
        Self.jfields_Properties()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF("Start/Tag", Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.propertiesHashMap_Properties = StdUtil_S.getInstance().createHashMap()
        Return Self
    End Method
    

    Method getPropertiesHashMap:HashMap()
        Return Self.propertiesHashMap_Properties
    End Method
    

    Method doEndTag:Int()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().JSPTAG) Then
            Self.logUtil_t.putF("Tag Ended", Self, "doEndTag")
        End If
        Self.propertiesHashMap_Properties = StdUtil_S.getInstance().createHashMap()
        Return TagSupport_S.jc().EVAL_PAGE
    End Method
End Type

Type Properties_S
    Global jinst:Properties_S

    Function jc:Properties_S()
        If jinst = Null Then
            jinst = New Properties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


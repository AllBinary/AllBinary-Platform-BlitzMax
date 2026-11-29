' Generated Code Do Not Modify
' package org.allbinary.business.context
' juses LogUtil CommonStrings HashMap PageContext LogConfigTypes LogConfigTypeFactory WeblisketSession WeblisketSessionInterface

Type AbContext Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field propertiesHashMap_AbContext:HashMap
    Field pageContext_AbContext_t:PageContext

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_AbContext()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_AbContext:AbContext(propertiesHashMap:HashMap, pageContext_l:PageContext)
        Self.jfields_AbContext()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Properties HashMap: " + propertiesHashMap.toString(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.propertiesHashMap_AbContext = propertiesHashMap
        Self.pageContext_AbContext_t = pageContext_l
        Return Self
    End Method
    

    Method getWeblisketSession:WeblisketSessionInterface()
        Return New WeblisketSession.jinit_WeblisketSession(Self.propertiesHashMap_AbContext, Self.pageContext_AbContext_t)
    End Method
    

    Method getPageContext:PageContext()
        Return Self.pageContext_AbContext_t
    End Method
    

    Method getPropertiesHashMap:HashMap()
        Return Self.propertiesHashMap_AbContext
    End Method
End Type

Type AbContext_S
    Global jinst:AbContext_S

    Function jc:AbContext_S()
        If jinst = Null Then
            jinst = New AbContext_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


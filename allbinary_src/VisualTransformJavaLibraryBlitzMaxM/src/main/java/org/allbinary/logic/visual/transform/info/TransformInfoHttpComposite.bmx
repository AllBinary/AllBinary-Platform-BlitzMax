' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.info
' juses LogUtil CommonStrings TransformInfoHttpInterface LogConfigTypes LogConfigTypeFactory TransformInfoInterface Exception WeblisketSession PageContext HashMap

Type TransformInfoHttpComposite Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field transformInfoInterface_TransformInfoHttpComposite:TransformInfoHttpInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TransformInfoHttpComposite()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_TransformInfoHttpComposite:TransformInfoHttpComposite(transformInfoInterface_l:TransformInfoInterface)
        Self.jfields_TransformInfoHttpComposite()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("View Name: " + transformInfoInterface_l.getName(), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Self.transformInfoInterface_TransformInfoHttpComposite = TransformInfoHttpInterface(transformInfoInterface_l)
        Return Self
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Self.transformInfoInterface_TransformInfoHttpComposite
    End Method
    

    Method getWeblisketSession:WeblisketSession()
        Return New WeblisketSession.jinit_WeblisketSession(Self.getPropertiesHashMap(), Self.getPageContext())
    End Method
    

    Method getPageContext:PageContext()
        Return Self.transformInfoInterface_TransformInfoHttpComposite.getPageContext()
    End Method
    

    Method getPropertiesHashMap:HashMap()
        Return Self.transformInfoInterface_TransformInfoHttpComposite.getPropertiesHashMap()
    End Method
End Type

Type TransformInfoHttpComposite_S
    Global jinst:TransformInfoHttpComposite_S

    Function jc:TransformInfoHttpComposite_S()
        If jinst = Null Then
            jinst = New TransformInfoHttpComposite_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


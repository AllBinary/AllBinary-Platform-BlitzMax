' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses NoShippingModule DomNodeInterface LogUtil JBoolean Document Node ShippingMethodData ModDomHelper LogConfigTypes LogConfigTypeFactory Exception

Type NoShippingModuleView Extends NoShippingModule Implements DomNodeInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_NoShippingModuleView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_NoShippingModuleView:NoShippingModuleView()
        Self.jinit_NoShippingModule()
        Self.jfields_NoShippingModuleView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return Null
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method toXmlDoc:Document()
        Return Null
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Try
            Local shippingMethodNode:Node = document_l.createElement(ShippingMethodData_S.jc().NAME)
            shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ShippingMethodData_S.jc().NAME, Self.getName()))
            shippingMethodNode.appendChild(ModDomHelper_S.createNameValueNodes(document_l, ShippingMethodData_S.jc().DESCRIPTION, Self.getDescription()))
            Return shippingMethodNode
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlNode", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Return ""
    End Method
    

    Method view:String()
        Return ""
    End Method
End Type

Type NoShippingModuleView_S
    Global jinst:NoShippingModuleView_S

    Function jc:NoShippingModuleView_S()
        If jinst = Null Then
            jinst = New NoShippingModuleView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


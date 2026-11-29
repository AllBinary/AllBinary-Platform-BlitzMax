' Generated Code Do Not Modify
' package org.allbinary.business.user.commerce.shipping.modules
' juses BasicWeightShippingModule DomNodeInterface LogUtil JBoolean Document Node ShippingMethodData ModDomHelper LogConfigTypes LogConfigTypeFactory Exception DomDocumentHelper

Type BasicWeightShippingModuleView Extends BasicWeightShippingModule Implements DomNodeInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicWeightShippingModuleView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_BasicWeightShippingModuleView:BasicWeightShippingModuleView()
        Self.jinit_BasicWeightShippingModule()
        Self.jfields_BasicWeightShippingModuleView()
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
    

    Method validationInfo:String()
        Return ""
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
    

    Method toXmlDoc:Document()
        Try
            Local document_l:Document = DomDocumentHelper_S.create()
            Return document_l
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "toXmlDoc", e)
            End If
            Return Null
        End Try
        Return Null
    End Method
    

    Method view:String()
        Try
            Return Self.commonStrings_t.NOT_IMPLEMENTED
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLLOGGING) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "view", e)
            End If
            Return ""
        End Try
        Return ""
    End Method
End Type

Type BasicWeightShippingModuleView_S
    Global jinst:BasicWeightShippingModuleView_S

    Function jc:BasicWeightShippingModuleView_S()
        If jinst = Null Then
            jinst = New BasicWeightShippingModuleView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


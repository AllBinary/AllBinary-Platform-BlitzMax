' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.includes.globals
' juses Validation DomNodeInterface LogUtil StoreFrontInterface StoreFrontFactory Exception CommonStrings Document JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node GlobalsData StoreFrontView

Type GlobalsValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field storeFrontInterface_GlobalsValidation_t:StoreFrontInterface

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GlobalsValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GlobalsValidation:GlobalsValidation(storeName:String)
        Self.jinit_Validation()
        Self.jfields_GlobalsValidation()
        Self.storeFrontInterface_GlobalsValidation_t = StoreFrontFactory_S.getInstance(storeName)
        Return Self
    End Method
    

    Method jinit_GlobalsValidation:GlobalsValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_GlobalsValidation()
        Throw New Exception.jinit_Exception(CommonStrings_S.getInstance().NOT_IMPLEMENTED)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = document_l.createElement(GlobalsData_S.jc().NAME)
        node_l.appendChild(New StoreFrontView.jinit_StoreFrontView(Self.storeFrontInterface_GlobalsValidation_t).toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type GlobalsValidation_S
    Global jinst:GlobalsValidation_S

    Function jc:GlobalsValidation_S()
        If jinst = Null Then
            jinst = New GlobalsValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


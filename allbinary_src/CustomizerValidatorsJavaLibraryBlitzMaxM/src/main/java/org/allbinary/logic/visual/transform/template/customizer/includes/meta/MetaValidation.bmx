' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.includes.meta
' juses Validation DomNodeInterface LogUtil HtmlMetaAttributeDataFactory HtmlMetaAttributeData Exception CommonStrings Document JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node StdUtil HashMap HtmlMetaData ModDomHelper

Type MetaValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field label_MetaValidation:String
    Field name_MetaValidation:String
    Field httpEquiv_MetaValidation:String
    Field content_MetaValidation:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MetaValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MetaValidation:MetaValidation(htmlMetaAttributeData_l:HtmlMetaAttributeData, label:String, attributeValue:String, contentValue:String)
        Self.jinit_Validation()
        Self.jfields_MetaValidation()
        Self.label_MetaValidation = label
        If htmlMetaAttributeData_l.equals(HtmlMetaAttributeDataFactory_S.getInstance().HTTP_EQUIV) Then
            Self.httpEquiv_MetaValidation = attributeValue
        ElseIf htmlMetaAttributeData_l.equals(HtmlMetaAttributeDataFactory_S.getInstance().NAME) Then
            Self.name_MetaValidation = attributeValue
        End If
        Self.content_MetaValidation = contentValue
        Return Self
    End Method
    

    Method jinit_MetaValidation:MetaValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_MetaValidation()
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
    

    Method toHashMap:HashMap()
        Local hashMap_l:HashMap = StdUtil_S.getInstance().createHashMap()
        Local htmlMetaAttributeDataFactory_l:HtmlMetaAttributeDataFactory = HtmlMetaAttributeDataFactory_S.getInstance()
        hashMap_l.put(HtmlMetaData_S.getInstance().LABEL, Self.label_MetaValidation)
        hashMap_l.put(htmlMetaAttributeDataFactory_l.NAME.toString(), Self.name_MetaValidation)
        hashMap_l.put(htmlMetaAttributeDataFactory_l.HTTP_EQUIV.toString(), Self.httpEquiv_MetaValidation)
        hashMap_l.put(htmlMetaAttributeDataFactory_l.CONTENT.toString(), Self.content_MetaValidation)
        Return hashMap_l
    End Method
    

    Method toXmlNode:Node(document_l:Document)
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, HtmlMetaData_S.getInstance().NAME.toString(), Self.toHashMap())
        Return node_l
    End Method
End Type

Type MetaValidation_S
    Global jinst:MetaValidation_S

    Function jc:MetaValidation_S()
        If jinst = Null Then
            jinst = New MetaValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


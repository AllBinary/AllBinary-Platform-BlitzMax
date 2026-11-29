' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.includes.meta
' juses Validation DomNodeInterface LogUtil StoreFrontInterface BasicArrayList StoreFrontFactory BasicArrayListD MetaValidation HtmlMetaAttributeDataFactory HtmlMetaAttributeValuesData Exception CommonStrings Document JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node HtmlMetasData

Type MetasValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field storeFrontInterface_MetasValidation_t:StoreFrontInterface
    Field metaValidationVector_MetasValidation:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MetasValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_MetasValidation:MetasValidation(storeName:String)
        Self.jinit_Validation()
        Self.jfields_MetasValidation()
        Self.storeFrontInterface_MetasValidation_t = StoreFrontFactory_S.getInstance(storeName)
        Self.metaValidationVector_MetasValidation = New BasicArrayListD.jinit_BasicArrayListD()
        Local contentValue:String = Self.storeFrontInterface_MetasValidation_t.getName() + " E-Commerce Site"
        Local keywordsMetaValidation:MetaValidation = New MetaValidation.jinit_MetaValidation(HtmlMetaAttributeDataFactory_S.getInstance().NAME, "Keywords", HtmlMetaAttributeValuesData_S.getInstance().KEYWORDS, contentValue)
        Local abstractMetaValidation:MetaValidation = New MetaValidation.jinit_MetaValidation(HtmlMetaAttributeDataFactory_S.getInstance().NAME, "Abstract", HtmlMetaAttributeValuesData_S.getInstance().ABSTRACT_, contentValue)
        Local descriptionMetaValidation:MetaValidation = New MetaValidation.jinit_MetaValidation(HtmlMetaAttributeDataFactory_S.getInstance().NAME, "Description", HtmlMetaAttributeValuesData_S.getInstance().DESCRIPTION, contentValue)
        Self.metaValidationVector_MetasValidation.add(keywordsMetaValidation)
        Self.metaValidationVector_MetasValidation.add(abstractMetaValidation)
        Self.metaValidationVector_MetasValidation.add(descriptionMetaValidation)
        Return Self
    End Method
    

    Method jinit_MetasValidation:MetasValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_MetasValidation()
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
        Local node_l:Node = document_l.createElement(HtmlMetasData_S.getInstance().NAME)
        Local metaArray:MetaValidation[] = MetaValidation[](Self.metaValidationVector_MetasValidation.toArrayType(New MetaValidation[Self.metaValidationVector_MetasValidation.size()]))
        Local size:Int = metaArray.Length
        If 1 Then
            Local i:Int = 0
            #jl1
            While i < size
            Local metaValidation_l:MetaValidation = metaArray[i]
            node_l.appendChild(metaValidation_l.toXmlNode(document_l))
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type MetasValidation_S
    Global jinst:MetasValidation_S

    Function jc:MetasValidation_S()
        If jinst = Null Then
            jinst = New MetasValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


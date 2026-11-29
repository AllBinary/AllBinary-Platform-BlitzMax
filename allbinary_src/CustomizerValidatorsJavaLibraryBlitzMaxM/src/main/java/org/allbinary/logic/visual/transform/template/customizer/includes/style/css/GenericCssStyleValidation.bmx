' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.includes.style.css
' juses Validation DomNodeInterface LogUtil StylesData NodeList Document Exception HashMap JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Node ModDomHelper BodyData StringUtil

Type GenericCssStyleValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericCssStyleValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericCssStyleValidation:GenericCssStyleValidation()
        Self.jinit_Validation()
        Self.jfields_GenericCssStyleValidation()
        Return Self
    End Method
    

    Method jinit_GenericCssStyleValidation:GenericCssStyleValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_GenericCssStyleValidation()
        Local nodeList_l:NodeList = document_l.getElementsByTagName(StylesData_S.getInstance().NAME)
        Return Self
    End Method
    

    Method jinit_GenericCssStyleValidation:GenericCssStyleValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Self.jfields_GenericCssStyleValidation()
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.IS_VALID)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("End: " + JR.str(isValid), Self, Self.commonStrings_t.IS_VALID)
            End If
            Return isValid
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
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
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
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, BodyData_S.getInstance().NAME, StringUtil_S.getInstance().EMPTY_STRING)
        Return node_l
    End Method
End Type

Type GenericCssStyleValidation_S
    Global jinst:GenericCssStyleValidation_S

    Function jc:GenericCssStyleValidation_S()
        If jinst = Null Then
            jinst = New GenericCssStyleValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


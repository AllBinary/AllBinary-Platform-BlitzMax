' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.page
' juses Validation DomNodeInterface LogUtil TitleValidation DomSearchHelper TitleData PageData Node Document Exception HashMap JBoolean LogConfigTypes LogConfigTypeFactory StringMaker

Type PageValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field title_PageValidation:TitleValidation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PageValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_PageValidation:PageValidation()
        Self.jinit_Validation()
        Self.jfields_PageValidation()
        Self.title_PageValidation = New TitleValidation.jinit_TitleValidation()
        Return Self
    End Method
    

    Method jinit_PageValidation:PageValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_PageValidation()
        Local node_l:Node = DomSearchHelper_S.getNode(TitleData_S.getInstance().NAME, document_l.getElementsByTagName(PageData_S.getInstance().NAME))
        Self.title_PageValidation = New TitleValidation.jinit_TitleValidation(node_l)
        Return Self
    End Method
    

    Method jinit_PageValidation:PageValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Self.jfields_PageValidation()
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Self.title_PageValidation = New TitleValidation.jinit_TitleValidation(hashMap_l)
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("PageValidation", Self, Self.commonStrings_t.IS_VALID)
            End If
            If (Not Self.title_PageValidation.isValid().booleanValue()) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("PageValidation: " + JR.str(valid), Self, Self.commonStrings_t.IS_VALID)
            End If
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
            If (Not Self.title_PageValidation.isValid().booleanValue()) Then
                stringBuffer.append(Self.title_PageValidation.validationInfo())
            End If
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
        Local node_l:Node = document_l.createElement(PageData_S.getInstance().NAME)
        node_l.appendChild(Self.title_PageValidation.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type PageValidation_S
    Global jinst:PageValidation_S

    Function jc:PageValidation_S()
        If jinst = Null Then
            jinst = New PageValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


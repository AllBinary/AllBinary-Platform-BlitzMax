' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.hedges.heading
' juses Validation DomNodeInterface LogUtil TitleValidation LogoValidation HeadingData NodeList DomSearchHelper TitleData Node LogoData Document Exception HashMap JBoolean LogConfigTypes LogConfigTypeFactory StringMaker

Type HeadingValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field title_HeadingValidation:TitleValidation
    Field logo_HeadingValidation:LogoValidation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_HeadingValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_HeadingValidation:HeadingValidation()
        Self.jinit_Validation()
        Self.jfields_HeadingValidation()
        Self.title_HeadingValidation = New TitleValidation.jinit_TitleValidation()
        Self.logo_HeadingValidation = New LogoValidation.jinit_LogoValidation()
        Return Self
    End Method
    

    Method jinit_HeadingValidation:HeadingValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_HeadingValidation()
        Local headingNodeList:NodeList = document_l.getElementsByTagName(HeadingData_S.jc().NAME)
        Local titleNode:Node = DomSearchHelper_S.getNode(TitleData_S.getInstance().NAME, headingNodeList.item(0).getChildNodes())
        Local logoNode:Node = DomSearchHelper_S.getNode(LogoData_S.getInstance().NAME, headingNodeList.item(0).getChildNodes())
        Self.title_HeadingValidation = New TitleValidation.jinit_TitleValidation(titleNode)
        Self.logo_HeadingValidation = New LogoValidation.jinit_LogoValidation(logoNode)
        Return Self
    End Method
    

    Method jinit_HeadingValidation:HeadingValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Self.jfields_HeadingValidation()
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Self.title_HeadingValidation = New TitleValidation.jinit_TitleValidation(hashMap_l)
        Self.logo_HeadingValidation = New LogoValidation.jinit_LogoValidation(hashMap_l)
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            Local titleValid:JBoolean = JBoolean_S.jc().TRUE_
            Local logoValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.IS_VALID)
            End If
            If (Not Self.title_HeadingValidation.isValid().booleanValue()) Then
                titleValid = JBoolean_S.jc().FALSE_
            End If
            If (Not Self.logo_HeadingValidation.isValid().booleanValue()) Then
                logoValid = JBoolean_S.jc().FALSE_
            Else
                Self.logo_HeadingValidation.processLogoFile()
            End If
            If (Not titleValid.booleanValue()) And (Not logoValid.booleanValue()) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("HeadingValidation: " + JR.str(valid), Self, Self.commonStrings_t.IS_VALID)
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
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            Local titleValid:JBoolean = JBoolean_S.jc().TRUE_
            Local logoValid:JBoolean = JBoolean_S.jc().TRUE_
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If (Not Self.title_HeadingValidation.isValid().booleanValue()) Then
                titleValid = JBoolean_S.jc().FALSE_
            End If
            If (Not Self.logo_HeadingValidation.isValid().booleanValue()) Then
                logoValid = JBoolean_S.jc().FALSE_
            End If
            If (Not titleValid.booleanValue()) And (Not logoValid.booleanValue()) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If (Not valid.booleanValue()) Then
                stringBuffer.append("Include a title and/or logo for the header.")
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
        Local node_l:Node = document_l.createElement(HeadingData_S.jc().NAME)
        node_l.appendChild(Self.logo_HeadingValidation.toXmlNode(document_l))
        node_l.appendChild(Self.title_HeadingValidation.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type HeadingValidation_S
    Global jinst:HeadingValidation_S

    Function jc:HeadingValidation_S()
        If jinst = Null Then
            jinst = New HeadingValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


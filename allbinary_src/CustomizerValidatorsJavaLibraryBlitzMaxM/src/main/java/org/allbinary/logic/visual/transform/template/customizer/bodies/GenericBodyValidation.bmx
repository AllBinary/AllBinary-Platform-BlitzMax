' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.bodies
' juses Validation DomNodeInterface LogUtil StringUtil BodyData NodeList Node DomSearchHelper DomData DomNodeHelper Document Exception HashMap JBoolean LogConfigTypes LogConfigTypeFactory StringValidationUtil AbSqlData StringMaker ModDomHelper

Type GenericBodyValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field body_GenericBodyValidation:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GenericBodyValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_GenericBodyValidation:GenericBodyValidation()
        Self.jinit_Validation()
        Self.jfields_GenericBodyValidation()
        Self.body_GenericBodyValidation = StringUtil_S.getInstance().EMPTY_STRING
        Return Self
    End Method
    

    Method jinit_GenericBodyValidation:GenericBodyValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_GenericBodyValidation()
        Local nodeList_l:NodeList = document_l.getElementsByTagName(BodyData_S.getInstance().NAME)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local aBodyNode:Node = nodeList_l.item(index)
            Local aBodyValueNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, aBodyNode.getChildNodes())
            Self.body_GenericBodyValidation = DomNodeHelper_S.getTextNodeValue(aBodyValueNode)
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method jinit_GenericBodyValidation:GenericBodyValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Self.jfields_GenericBodyValidation()
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Self.body_GenericBodyValidation = String(hashMap_l.get(BodyData_S.getInstance().NAME))
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.IS_VALID)
            End If
            If (Not StringValidationUtil_S.getInstance().isValidNotRequired(Self.body_GenericBodyValidation, BodyData_S.getInstance().MIN, AbSqlData_S.jc().MAXBLOB)) Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("BodyValidation: " + JR.str(isValid), Self, Self.commonStrings_t.IS_VALID)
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
            If 1 Then
                stringBuffer.append("Error: Data submitted is < ")
                stringBuffer.appendint(BodyData_S.getInstance().MIN)
                stringBuffer.append(" or > ")
                stringBuffer.appendint(AbSqlData_S.jc().MAXBLOB)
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
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, BodyData_S.getInstance().NAME, Self.body_GenericBodyValidation)
        Return node_l
    End Method
End Type

Type GenericBodyValidation_S
    Global jinst:GenericBodyValidation_S

    Function jc:GenericBodyValidation_S()
        If jinst = Null Then
            jinst = New GenericBodyValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


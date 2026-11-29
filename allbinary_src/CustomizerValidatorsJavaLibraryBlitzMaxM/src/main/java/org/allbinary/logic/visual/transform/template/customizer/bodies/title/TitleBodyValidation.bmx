' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.bodies.title
' juses Validation DomNodeInterface LogUtil TitleNotRequiredValidation LogConfigTypes LogConfigTypeFactory StringUtil BodyData NodeList Node DomSearchHelper DomData DomNodeHelper TitleData Document Exception HashMap JBoolean StringValidationUtil AbSqlData StringMaker ModDomHelper

Type TitleBodyValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field body_TitleBodyValidation:String
    Field titleValidation_TitleBodyValidation:TitleNotRequiredValidation

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleBodyValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TitleBodyValidation:TitleBodyValidation()
        Self.jinit_Validation()
        Self.jfields_TitleBodyValidation()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        Self.body_TitleBodyValidation = stringUtil_l.EMPTY_STRING
        Self.titleValidation_TitleBodyValidation = New TitleNotRequiredValidation.jinit_TitleNotRequiredValidation()
        Return Self
    End Method
    

    Method jinit_TitleBodyValidation:TitleBodyValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_TitleBodyValidation()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF(Self.commonStrings_t.CONSTRUCTOR, Self, "Constructor(document)")
        End If
        Local nodeList_l:NodeList = document_l.getElementsByTagName(BodyData_S.getInstance().NAME)
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < nodeList_l.getLength()
            Local aBodyNode:Node = nodeList_l.item(index)
            Local aBodyValueNode:Node = DomSearchHelper_S.getNode(DomData_S.jc().VALUE, aBodyNode.getChildNodes())
            Self.body_TitleBodyValidation = DomNodeHelper_S.getTextNodeValue(aBodyValueNode)
            Local titleNode:Node = DomSearchHelper_S.getNode(TitleData_S.getInstance().NAME, aBodyNode.getChildNodes())
            Self.titleValidation_TitleBodyValidation = New TitleNotRequiredValidation.jinit_TitleNotRequiredValidation(titleNode)
            If index > 1 Then
                If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                    Self.logUtil_t.putF("To Many Body Nodes", Self, Self.commonStrings_t.CONSTRUCTOR)
                End If
            End If
                index :+ 1
            Wend
        End If
        Return Self
    End Method
    

    Method jinit_TitleBodyValidation:TitleBodyValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Self.jfields_TitleBodyValidation()
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF(Self.commonStrings_t.START, Self, "Constructor(hashmap)")
        End If
        Self.getFormData(hashMap_l)
        Return Self
    End Method
    

    Method getFormData(hashMap_l:HashMap)
        Self.body_TitleBodyValidation = String(hashMap_l.get(BodyData_S.getInstance().NAME))
        Self.titleValidation_TitleBodyValidation = New TitleNotRequiredValidation.jinit_TitleNotRequiredValidation(hashMap_l)
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TitleBodyValidation", Self, Self.commonStrings_t.IS_VALID)
            End If
            If (Not StringValidationUtil_S.getInstance().isValidNotRequired(Self.body_TitleBodyValidation, BodyData_S.getInstance().MIN, AbSqlData_S.jc().MAXBLOB)) Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            If (Not Self.titleValidation_TitleBodyValidation.isValid().booleanValue()) Then
                isValid = JBoolean_S.jc().FALSE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TitleBodyValidation: " + JR.str(isValid), Self, Self.commonStrings_t.IS_VALID)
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
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
            Self.logUtil_t.putF("Title Body: " + Self.body_TitleBodyValidation, Self, "toXmlNode(document)")
        End If
        Local node_l:Node = ModDomHelper_S.createNameValueNodes(document_l, BodyData_S.getInstance().NAME, Self.body_TitleBodyValidation)
        node_l.appendChild(Self.titleValidation_TitleBodyValidation.toXmlNode(document_l))
        Return node_l
    End Method
End Type

Type TitleBodyValidation_S
    Global jinst:TitleBodyValidation_S

    Function jc:TitleBodyValidation_S()
        If jinst = Null Then
            jinst = New TitleBodyValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


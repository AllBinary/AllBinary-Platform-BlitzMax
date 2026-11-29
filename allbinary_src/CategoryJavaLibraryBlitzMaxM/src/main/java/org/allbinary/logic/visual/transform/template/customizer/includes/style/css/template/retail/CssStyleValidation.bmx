' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail
' juses Validation DomNodeInterface LogUtil BasicArrayList BasicArrayListD StylesValidationFactory Document Exception HashMap JBoolean LogConfigTypes LogConfigTypeFactory ValidationInterface StringMaker Node StylesData StyleData

Type CssStyleValidation Extends Validation Implements DomNodeInterface
    Field logUtil_t:LogUtil
    Field cssStyleElementVector:BasicArrayList

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssStyleValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CssStyleValidation:CssStyleValidation()
        Self.jinit_Validation()
        Self.jfields_CssStyleValidation()
        Self.cssStyleElementVector = New BasicArrayListD.jinit_BasicArrayListD()
        Return Self
    End Method
    

    Method jinit_CssStyleValidation:CssStyleValidation(document_l:Document)
        Self.jinit_Validation()
        Self.jfields_CssStyleValidation()
        Self.cssStyleElementVector = StylesValidationFactory_S.getInstance().getInstance(document_l)
        Return Self
    End Method
    

    Method jinit_CssStyleValidation:CssStyleValidation(hashMap_l:HashMap)
        Self.jinit_Validation()
        Self.jfields_CssStyleValidation()
        Self.cssStyleElementVector = StylesValidationFactory_S.getInstance(hashMap_l)
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local isValid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.IS_VALID)
            End If
            Local size:Int = Self.cssStyleElementVector.size()
            If 1 Then
                Local i:Int = 0
                #jl1
                While i < size
                Local styleValidationInterface:ValidationInterface = ValidationInterface(Self.cssStyleElementVector.get(i))
                If (Not styleValidationInterface.isValid().booleanValue()) Then
                    isValid = JBoolean_S.jc().FALSE_
                End If
                    i :+ 1
                Wend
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
        Local node_l:Node = document_l.createElement(StylesData_S.getInstance().NAME)
        Local styleNode:Node = document_l.createElement(StyleData_S.getInstance().NAME)
        node_l.appendChild(styleNode)
        Local size:Int = Self.cssStyleElementVector.size()
        If 1 Then
            Local i:Int = 0
            #jl2
            While i < size
            Local styleDomNodeInterface:DomNodeInterface = DomNodeInterface(Self.cssStyleElementVector.get(i))
            styleNode.appendChild(styleDomNodeInterface.toXmlNode(document_l))
                i :+ 1
            Wend
        End If
        Return node_l
    End Method
End Type

Type CssStyleValidation_S
    Global jinst:CssStyleValidation_S

    Function jc:CssStyleValidation_S()
        If jinst = Null Then
            jinst = New CssStyleValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


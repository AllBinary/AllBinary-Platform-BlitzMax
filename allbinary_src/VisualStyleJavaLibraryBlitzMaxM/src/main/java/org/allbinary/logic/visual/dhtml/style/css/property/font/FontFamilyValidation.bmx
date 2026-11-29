' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css.property.font
' juses FontFamilyView ValidationInterface LogUtil Node Exception JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Document

Type FontFamilyValidation Extends FontFamilyView Implements ValidationInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FontFamilyValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_FontFamilyValidation:FontFamilyValidation()
        Self.jinit_FontFamilyView()
        Self.jfields_FontFamilyValidation()
        Return Self
    End Method
    

    Method jinit_FontFamilyValidation:FontFamilyValidation(node_l:Node)
        Self.jinit_FontFamilyView(node_l)
        Self.jfields_FontFamilyValidation()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("FontFamilyValidation", Self, Self.commonStrings_t.IS_VALID)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("CssValidation: " + JR.str(valid), Self, Self.commonStrings_t.IS_VALID)
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate data", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Css Font Family Property Validation Error")
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation info error", Self, "validationInfo()", e)
            End If
            Return "Error Validating Data"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
End Type

Type FontFamilyValidation_S
    Global jinst:FontFamilyValidation_S

    Function jc:FontFamilyValidation_S()
        If jinst = Null Then
            jinst = New FontFamilyValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


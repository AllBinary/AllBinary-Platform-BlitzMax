' Generated Code Do Not Modify
' package org.allbinary.logic.visual.dhtml.style.css
' juses CssElementView ValidationInterface LogUtil Node Exception JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Document

Type CssElementValidation Extends CssElementView Implements ValidationInterface
    ' logUtil is the field of CssElementView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CssElementValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CssElementValidation:CssElementValidation()
        Self.jinit_CssElementView()
        Self.jfields_CssElementValidation()
        Return Self
    End Method
    

    Method jinit_CssElementValidation:CssElementValidation(node_l:Node)
        Self.jinit_CssElementView(node_l)
        Self.jfields_CssElementValidation()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("CssElementValidation", Self, Self.commonStrings_t.IS_VALID)
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("CssElementValidation: " + JR.str(valid), Self, Self.commonStrings_t.IS_VALID)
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
            stringBuffer.append(Self.getValue())
            stringBuffer.append(" Css Style is not valid.")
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

Type CssElementValidation_S
    Global jinst:CssElementValidation_S

    Function jc:CssElementValidation_S()
        If jinst = Null Then
            jinst = New CssElementValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.widgets.title
' juses TitleView ValidationInterface LogUtil Node Exception HashMap LogConfigTypes LogConfigTypeFactory JBoolean StringValidationUtil TitleData StringMaker Document

Type TitleNotRequiredValidation Extends TitleView Implements ValidationInterface
    ' logUtil is the field of TitleView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleNotRequiredValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TitleNotRequiredValidation:TitleNotRequiredValidation()
        Self.jinit_TitleView()
        Self.jfields_TitleNotRequiredValidation()
        Return Self
    End Method
    

    Method jinit_TitleNotRequiredValidation:TitleNotRequiredValidation(node_l:Node)
        Self.jinit_TitleView(node_l)
        Self.jfields_TitleNotRequiredValidation()
        Return Self
    End Method
    

    Method jinit_TitleNotRequiredValidation:TitleNotRequiredValidation(hashMap_l:HashMap)
        Self.jinit_TitleView(hashMap_l)
        Self.jfields_TitleNotRequiredValidation()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF(Self.commonStrings_t.START, Self, Self.commonStrings_t.IS_VALID)
            End If
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If (Not StringValidationUtil_S.getInstance().isValidNotRequired(Self.getTitle(), 0, TitleData_S.getInstance().MAXLEN)) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
                stringBuffer.append("Title: ")
                stringBuffer.append(Self.getTitle())
                stringBuffer.append("End: ")
                stringBuffer.appendboolean(valid)
                Self.logUtil_t.putF(stringBuffer.toString(), Self, Self.commonStrings_t.IS_VALID)
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Title is not valid.")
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
End Type

Type TitleNotRequiredValidation_S
    Global jinst:TitleNotRequiredValidation_S

    Function jc:TitleNotRequiredValidation_S()
        If jinst = Null Then
            jinst = New TitleNotRequiredValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


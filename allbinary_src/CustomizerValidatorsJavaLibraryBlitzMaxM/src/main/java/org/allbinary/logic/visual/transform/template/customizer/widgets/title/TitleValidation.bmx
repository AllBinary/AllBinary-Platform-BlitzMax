' Generated Code Do Not Modify
' package org.allbinary.logic.visual.transform.template.customizer.widgets.title
' juses TitleView ValidationInterface LogUtil Node Exception HashMap LogConfigTypes LogConfigTypeFactory JBoolean StringValidationUtil TitleData StringMaker Document

Type TitleValidation Extends TitleView Implements ValidationInterface
    ' logUtil is the field of TitleView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_TitleValidation()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_TitleValidation:TitleValidation()
        Self.jinit_TitleView()
        Self.jfields_TitleValidation()
        Return Self
    End Method
    

    Method jinit_TitleValidation:TitleValidation(node_l:Node)
        Self.jinit_TitleView(node_l)
        Self.jfields_TitleValidation()
        Return Self
    End Method
    

    Method jinit_TitleValidation:TitleValidation(hashMap_l:HashMap)
        Self.jinit_TitleView(hashMap_l)
        Self.jfields_TitleValidation()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TitleValidation", Self, Self.commonStrings_t.IS_VALID)
            End If
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If (Not StringValidationUtil_S.getInstance().isValidRequired(Self.getTitle(), 1, TitleData_S.getInstance().MAXLEN)) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEW) Then
                Self.logUtil_t.putF("TitleValidation: " + JR.str(valid), Self, Self.commonStrings_t.IS_VALID)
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

Type TitleValidation_S
    Global jinst:TitleValidation_S

    Function jc:TitleValidation_S()
        If jinst = Null Then
            jinst = New TitleValidation_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


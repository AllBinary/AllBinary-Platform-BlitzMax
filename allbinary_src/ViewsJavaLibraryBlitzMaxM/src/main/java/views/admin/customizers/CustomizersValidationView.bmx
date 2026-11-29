' Generated Code Do Not Modify
' package views.admin.customizers
' juses CustomizersView ValidationComponentInterface LogUtil TransformInfoInterface Exception JBoolean LogConfigTypes LogConfigTypeFactory Document Node

Type CustomizersValidationView Extends CustomizersView Implements ValidationComponentInterface
    ' logUtil is the field of CustomizersView

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomizersValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CustomizersValidationView:CustomizersValidationView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_CustomizersView(transformInfoInterface_l)
        Self.jfields_CustomizersValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            If Self.customizersVector.size() > 0 Then
                Return JBoolean_S.jc().TRUE_
            Else
                Return JBoolean_S.jc().FALSE_
            End If
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to validate", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Return "No Customizers"
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().VIEWERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Getting Validation Info"
        End Try
        Return ""
    End Method
    

    Method toValidationInfoDoc:Document()
        Return Null
    End Method
    

    Method toValidationInfoNode:Node(document_l:Document)
        Return Null
    End Method
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type CustomizersValidationView_S
    Global jinst:CustomizersValidationView_S

    Function jc:CustomizersValidationView_S()
        If jinst = Null Then
            jinst = New CustomizersValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


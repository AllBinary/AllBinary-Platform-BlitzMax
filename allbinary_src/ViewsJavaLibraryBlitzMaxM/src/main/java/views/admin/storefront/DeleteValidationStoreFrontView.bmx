' Generated Code Do Not Modify
' package views.admin.storefront
' juses StoreFrontComponent ValidationComponentInterface LogUtil TransformInfoInterface Exception JBoolean StoreFrontFactory LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type DeleteValidationStoreFrontView Extends StoreFrontComponent Implements ValidationComponentInterface
    ' logUtil is the field of StoreFrontComponent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_DeleteValidationStoreFrontView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_DeleteValidationStoreFrontView:DeleteValidationStoreFrontView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_StoreFrontComponent(transformInfoInterface_l)
        Self.jfields_DeleteValidationStoreFrontView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If Self.newStoreFrontInterface.isNameValid() = JBoolean_S.jc().FALSE_ Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If StoreFrontFactory_S.getInstance(Self.newStoreFrontInterface.getName()) = Null Then
                valid = JBoolean_S.jc().FALSE_
            End If
            Self.newStoreFrontInterface = StoreFrontFactory_S.getInstance(Self.newStoreFrontInterface.getName())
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
            If Self.newStoreFrontInterface.isNameValid() = JBoolean_S.jc().FALSE_ Then
                stringBuffer.append(Self.newStoreFrontInterface.nameValidationInfo())
            End If
            If StoreFrontFactory_S.getInstance(Self.newStoreFrontInterface.getName()) = Null Then
                stringBuffer.append(JR.str(Self.newStoreFrontInterface) + " does not exist.<br>")
            End If
            Return "Unkown Error"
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
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type DeleteValidationStoreFrontView_S
    Global jinst:DeleteValidationStoreFrontView_S

    Function jc:DeleteValidationStoreFrontView_S()
        If jinst = Null Then
            jinst = New DeleteValidationStoreFrontView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


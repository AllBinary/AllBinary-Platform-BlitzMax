' Generated Code Do Not Modify
' package views.admin.storefront.statistics
' juses StoreFrontStatisticsComponent ValidationComponentInterface LogUtil StoreFrontInterface TransformInfoInterface Exception JBoolean LogConfigTypes LogConfigTypeFactory StringMaker Document Node

Type ValidationStoreFrontStatisticsView Extends StoreFrontStatisticsComponent Implements ValidationComponentInterface
    ' logUtil is the field of StoreFrontStatisticsComponent
    ' newStoreFrontInterface is the field of StoreFrontStatisticsComponent

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ValidationStoreFrontStatisticsView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_ValidationStoreFrontStatisticsView:ValidationStoreFrontStatisticsView(transformInfoInterface_l:TransformInfoInterface)
        Self.jinit_StoreFrontStatisticsComponent(transformInfoInterface_l)
        Self.jfields_ValidationStoreFrontStatisticsView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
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
            stringBuffer.append("Never")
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
    

    Method getTransformInfoInterface:TransformInfoInterface()
        Return Super.getTransformInfoInterface()
    End Method
End Type

Type ValidationStoreFrontStatisticsView_S
    Global jinst:ValidationStoreFrontStatisticsView_S

    Function jc:ValidationStoreFrontStatisticsView_S()
        If jinst = Null Then
            jinst = New ValidationStoreFrontStatisticsView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


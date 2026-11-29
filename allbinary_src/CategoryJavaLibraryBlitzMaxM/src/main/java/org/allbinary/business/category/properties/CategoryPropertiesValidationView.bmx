' Generated Code Do Not Modify
' package org.allbinary.business.category.properties
' juses CategoryPropertiesView ValidationInterface LogUtil CategoryPropertiesInterface JBoolean Exception StringMaker LogConfigTypes LogConfigTypeFactory Document Node

Type CategoryPropertiesValidationView Extends CategoryPropertiesView Implements ValidationInterface
    Field logUtil_t:LogUtil

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryPropertiesValidationView()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_CategoryPropertiesValidationView:CategoryPropertiesValidationView(categoryPropertiesInterface_l:CategoryPropertiesInterface)
        Self.jinit_CategoryPropertiesView(categoryPropertiesInterface_l)
        Self.jfields_CategoryPropertiesValidationView()
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Return Self.categoryPropertiesInterface_t.isValid()
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append(Self.categoryPropertiesInterface_t.validationInfo())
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

Type CategoryPropertiesValidationView_S
    Global jinst:CategoryPropertiesValidationView_S

    Function jc:CategoryPropertiesValidationView_S()
        If jinst = Null Then
            jinst = New CategoryPropertiesValidationView_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


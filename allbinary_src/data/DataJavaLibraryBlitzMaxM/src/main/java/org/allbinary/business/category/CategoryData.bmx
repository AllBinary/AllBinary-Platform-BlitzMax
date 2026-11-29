' Generated Code Do Not Modify
' package org.allbinary.business.category
' juses CommonDataFileStrings

Type CategoryData Extends JObject
    Field PARENT:String
    Field NAME:String
    Field PATH:String
    Field LABEL:String
    Field VIEW:String
    Field LEVEL:String
    Field REQUEST:String
    Field ROOTCATEGORY:String
    Field UNCRYPTED_EXTENSION:String
    Field ENCRYPTED_EXTENSION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CategoryData()
        Self.PARENT = "CATEGORY_PARENT"
        Self.NAME = "CATEGORY_NAME"
        Self.PATH = "CATEGORY_PATH"
        Self.LABEL = "CATEGORY_LABEL"
        Self.VIEW = "CATEGORY_VIEW_CATEGORY"
        Self.LEVEL = "CATEGORY_LEVEL"
        Self.REQUEST = "request"
        Self.ROOTCATEGORY = "Category"
        Self.UNCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().UNCRYPTED_EXTENSION
        Self.ENCRYPTED_EXTENSION = CommonDataFileStrings_S.getInstance().ENCRYPTED_EXTENSION
    End Method
    

    Method jinit_CategoryData:CategoryData()
        Self.jfields_CategoryData()
        Return Self
    End Method
End Type

Type CategoryData_S
    Global jinst:CategoryData_S
    Field instance:CategoryData

    Function jc:CategoryData_S()
        If jinst = Null Then
            jinst = New CategoryData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CategoryData.jinit_CategoryData()
    End Method
    

    Function getInstance:CategoryData()
        Return CategoryData_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.logic.java
' juses

Type FileExtensionData Extends JObject
    Field DOT_JAVA_SOURCE:String
    Field JAVA_SOURCE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_FileExtensionData()
        Self.DOT_JAVA_SOURCE = ".java"
        Self.JAVA_SOURCE = "java"
    End Method
    

    Method jinit_FileExtensionData:FileExtensionData()
        Self.jfields_FileExtensionData()
        Return Self
    End Method
End Type

Type FileExtensionData_S
    Global jinst:FileExtensionData_S
    Field instance:FileExtensionData

    Function jc:FileExtensionData_S()
        If jinst = Null Then
            jinst = New FileExtensionData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New FileExtensionData.jinit_FileExtensionData()
    End Method
    

    Function getInstance:FileExtensionData()
        Return FileExtensionData_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.media.image
' juses

Type ImageStrings Extends JObject
    Field PNG:String
    Field PNG_EXTENSION:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ImageStrings()
        Self.PNG = "PNG"
        Self.PNG_EXTENSION = ".png"
    End Method

    Method jinit_ImageStrings:ImageStrings()
        Self.jfields_ImageStrings()
        Return Self
    End Method
End Type

Type ImageStrings_S
    Global jinst:ImageStrings_S
    Field instance:ImageStrings

    Function jc:ImageStrings_S()
        If jinst = Null Then
            jinst = New ImageStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New ImageStrings.jinit_ImageStrings()
    End Method
    

    Function getInstance:ImageStrings()
        Return ImageStrings_S.jc().instance
    End Function
End Type


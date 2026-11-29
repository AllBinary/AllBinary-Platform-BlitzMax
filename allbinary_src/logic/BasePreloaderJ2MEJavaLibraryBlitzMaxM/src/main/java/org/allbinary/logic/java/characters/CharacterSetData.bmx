' Generated Code Do Not Modify
' package org.allbinary.logic.java.characters
' juses

Type CharacterSetData Extends JObject
    Field US_ASCII:String
    Field ISO_8859_1:String
    Field UTF_8:String
    Field UTF_16:String
    Field UTF_16BE:String
    Field UTF_16LE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CharacterSetData()
        Self.US_ASCII = "US-ASCII"
        Self.ISO_8859_1 = "ISO-8859-1"
        Self.UTF_8 = "UTF-8"
        Self.UTF_16 = "UTF-16"
        Self.UTF_16BE = "UTF-16BE"
        Self.UTF_16LE = "UTF-16LE"
    End Method
    

    Method jinit_CharacterSetData:CharacterSetData()
        Self.jfields_CharacterSetData()
        Return Self
    End Method
End Type

Type CharacterSetData_S
    Global jinst:CharacterSetData_S
    Field instance:CharacterSetData

    Function jc:CharacterSetData_S()
        If jinst = Null Then
            jinst = New CharacterSetData_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CharacterSetData.jinit_CharacterSetData()
    End Method
    

    Function getInstance:CharacterSetData()
        Return CharacterSetData_S.jc().instance
    End Function
End Type


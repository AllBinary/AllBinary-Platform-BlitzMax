' Generated Code Do Not Modify
' package org.allbinary.string
' juses

Type CommonPhoneStrings Extends JObject
    Field UP:String
    Field DOWN:String
    Field LEFT:String
    Field RIGHT:String
    Field ZERO:String
    Field ONE:String
    Field TWO:String
    Field THREE:String
    Field FOUR:String
    Field FIVE:String
    Field SIX:String
    Field SEVEN:String
    Field EIGHT:String
    Field NINE:String
    Field POUND:String
    Field STAR:String
    Field FIRE:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CommonPhoneStrings()
        Self.UP = "UP"
        Self.DOWN = "DOWN"
        Self.LEFT = "LEFT"
        Self.RIGHT = "RIGHT"
        Self.ZERO = "0"
        Self.ONE = "1"
        Self.TWO = "2"
        Self.THREE = "3"
        Self.FOUR = "4"
        Self.FIVE = "5"
        Self.SIX = "6"
        Self.SEVEN = "7"
        Self.EIGHT = "8"
        Self.NINE = "9"
        Self.POUND = "#"
        Self.STAR = "*"
        Self.FIRE = "FIRE"
    End Method

    Method jinit_CommonPhoneStrings:CommonPhoneStrings()
        Self.jfields_CommonPhoneStrings()
        Return Self
    End Method
End Type

Type CommonPhoneStrings_S
    Global jinst:CommonPhoneStrings_S
    Field instance:CommonPhoneStrings

    Function jc:CommonPhoneStrings_S()
        If jinst = Null Then
            jinst = New CommonPhoneStrings_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New CommonPhoneStrings.jinit_CommonPhoneStrings()
    End Method
    

    Function getInstance:CommonPhoneStrings()
        Return CommonPhoneStrings_S.jc().instance
    End Function
End Type


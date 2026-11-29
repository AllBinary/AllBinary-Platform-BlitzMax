' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses ValidatorBase ABTextFieldItem BooleanFactory JBoolean BasicArrayListD BasicArrayList StringMaker

Type TextFieldItemValidator Extends ValidatorBase
    Field textFieldItem_TextFieldItemValidator:ABTextFieldItem
    Field min_TextFieldItemValidator:Int
    Field max_TextFieldItemValidator:Int
    Field allowOnEmpty_TextFieldItemValidator:Int
    

    Method jinit_TextFieldItemValidator:TextFieldItemValidator(textFieldItem:ABTextFieldItem, min:Int, max:Int, allowOnEmpty:Int)
        Self.jinit_ValidatorBase()
        Self.textFieldItem_TextFieldItemValidator = textFieldItem
        Self.min_TextFieldItemValidator = min
        Self.max_TextFieldItemValidator = max
        Self.allowOnEmpty_TextFieldItemValidator = allowOnEmpty
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Local booleanFactory_l:BooleanFactory = BooleanFactory_S.getInstance()
        Local result:JBoolean = booleanFactory_l.TRUE_
        Local string__l:String = Self.textFieldItem_TextFieldItemValidator.getString()
        Local textLength:Int = (string__l).Length
        If ((textLength = 0) And Self.allowOnEmpty_TextFieldItemValidator) Or ((textLength > Self.min_TextFieldItemValidator) And (textLength < Self.max_TextFieldItemValidator)) Then
        Else
            If textLength < Self.min_TextFieldItemValidator Then
                result = booleanFactory_l.FALSE_
            ElseIf textLength > Self.max_TextFieldItemValidator Then
                result = booleanFactory_l.FALSE_
            End If
        End If
        Return result
    End Method
    

    Method toList:BasicArrayList()
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local string__l:String = Self.textFieldItem_TextFieldItemValidator.getString()
        Local textLength:Int = (string__l).Length
        If (textLength > Self.min_TextFieldItemValidator) And (textLength < Self.max_TextFieldItemValidator) Then
        Else
            Local label:String = Self.textFieldItem_TextFieldItemValidator.getLabel()
            Local name:String = (label)[0..(label).Length - 2]
            If textLength < Self.min_TextFieldItemValidator Then
                list.add(New StringMaker.jinit_StringMaker().append(name).append(" is to short").toString())
            ElseIf textLength > Self.max_TextFieldItemValidator Then
                list.add(New StringMaker.jinit_StringMaker().append(name).append(" is to long").toString())
            End If
        End If
        Return list
    End Method
End Type

Type TextFieldItemValidator_S
    Global jinst:TextFieldItemValidator_S

    Function jc:TextFieldItemValidator_S()
        If jinst = Null Then
            jinst = New TextFieldItemValidator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


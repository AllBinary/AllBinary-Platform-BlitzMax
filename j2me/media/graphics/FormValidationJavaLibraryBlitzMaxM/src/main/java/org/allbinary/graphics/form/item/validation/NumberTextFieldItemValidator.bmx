' Generated Code Do Not Modify
' package org.allbinary.graphics.form.item.validation
' juses ValidatorBase ABTextFieldItem BooleanFactory JBoolean JInteger BasicArrayListD BasicArrayList NumberFormatException SmallIntegerSingletonFactory StringMaker

Type NumberTextFieldItemValidator Extends ValidatorBase
    Field textFieldItem_NumberTextFieldItemValidator:ABTextFieldItem
    Field min_NumberTextFieldItemValidator:Int
    Field max_NumberTextFieldItemValidator:Int
    Field maxChars_NumberTextFieldItemValidator:Int
    

    Method jinit_NumberTextFieldItemValidator:NumberTextFieldItemValidator(textFieldItem:ABTextFieldItem, maxChars:Int, min:Int, max:Int)
        Self.jinit_ValidatorBase()
        Self.textFieldItem_NumberTextFieldItemValidator = textFieldItem
        Self.min_NumberTextFieldItemValidator = min
        Self.max_NumberTextFieldItemValidator = max
        Self.maxChars_NumberTextFieldItemValidator = maxChars
        Return Self
    End Method
    

    Method isNumberValid:JBoolean(value:JInteger)
        Return BooleanFactory_S.getInstance().TRUE_
    End Method
    

    Method toNumberVector:BasicArrayList(value:JInteger)
        Return New BasicArrayListD.jinit_BasicArrayListD()
    End Method
    

    Method isValid:JBoolean()
        Local result:JBoolean = BooleanFactory_S.getInstance().TRUE_
        Local string__l:String = Self.textFieldItem_NumberTextFieldItemValidator.getString()
        Local textLength:Int = (string__l).Length
        If (textLength > 0) And (textLength < Self.maxChars_NumberTextFieldItemValidator) Then
            Try
                JInteger_S.parseInt(Self.textFieldItem_NumberTextFieldItemValidator.getString())
            Catch e:NumberFormatException
                result = BooleanFactory_S.getInstance().FALSE_
            End Try
        Else
            If textLength < 1 Then
                result = BooleanFactory_S.getInstance().FALSE_
            ElseIf textLength > Self.maxChars_NumberTextFieldItemValidator Then
                result = BooleanFactory_S.getInstance().FALSE_
            End If
        End If
        Return result
    End Method
    

    Method toList:BasicArrayList()
        Local list:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        Local string__l:String = Self.textFieldItem_NumberTextFieldItemValidator.getString()
        Local textLength:Int = (string__l).Length
        Local label:String = Self.textFieldItem_NumberTextFieldItemValidator.getLabel()
        Local name:String = (label)[0..(label).Length - 2]
        Local smallIntegerSingletonFactory_l:SmallIntegerSingletonFactory = SmallIntegerSingletonFactory_S.getInstance()
        Local stringMaker_l:StringMaker = New StringMaker.jinit_StringMaker()
        If (textLength > 0) And (textLength < Self.maxChars_NumberTextFieldItemValidator) Then
            Try
                Local number:JInteger = JR.boxInteger(smallIntegerSingletonFactory_l.createInstance(JInteger_S.parseInt(Self.textFieldItem_NumberTextFieldItemValidator.getString())))
                If number.intValue() > Self.min_NumberTextFieldItemValidator Then
                    stringMaker_l.delete_(0, stringMaker_l.length())
                    list.add(stringMaker_l.append(name).append(" is to small").toString())
                ElseIf number.intValue() > Self.max_NumberTextFieldItemValidator Then
                    stringMaker_l.delete_(0, stringMaker_l.length())
                    list.add(stringMaker_l.append(name).append(" is to large").toString())
                End If
            Catch e:NumberFormatException
                stringMaker_l.delete_(0, stringMaker_l.length())
                list.add(stringMaker_l.append(name).append(" is not a number").toString())
            End Try
        Else
            If textLength < 1 Then
                stringMaker_l.delete_(0, stringMaker_l.length())
                list.add(stringMaker_l.append(name).append(" is to short").toString())
            ElseIf textLength > Self.maxChars_NumberTextFieldItemValidator Then
                stringMaker_l.delete_(0, stringMaker_l.length())
                list.add(stringMaker_l.append(name).append(" is to long").toString())
            End If
        End If
        Return list
    End Method
End Type

Type NumberTextFieldItemValidator_S
    Global jinst:NumberTextFieldItemValidator_S

    Function jc:NumberTextFieldItemValidator_S()
        If jinst = Null Then
            jinst = New NumberTextFieldItemValidator_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type


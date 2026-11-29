' Generated Code Do Not Modify
' package org.allbinary.input.automation.actions.script.condition.processors.input
' juses DefaultComboBoxModel KeySingletonFactory JInteger KeyStroke KeyStrokeMap JCharacter

Type KeyCharDefaultComboBoxModelFactory Extends JObject
    

    Method jinit_KeyCharDefaultComboBoxModelFactory:KeyCharDefaultComboBoxModelFactory()
        Return Self
    End Method
End Type

Type KeyCharDefaultComboBoxModelFactory_S
    Global jinst:KeyCharDefaultComboBoxModelFactory_S

    Function jc:KeyCharDefaultComboBoxModelFactory_S()
        If jinst = Null Then
            jinst = New KeyCharDefaultComboBoxModelFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
    

    Function getInstance:DefaultComboBoxModel()
        Local defaultComboBoxModel_l:DefaultComboBoxModel = New DefaultComboBoxModel.jinit_DefaultComboBoxModel()
        Local keyArray:JInteger[] = KeySingletonFactory_S.getArray()
        If 1 Then
            Local index:Int = 0
            #jl1
            While index < keyArray.Length
            Local nextKey:JInteger = keyArray[index]
            Local keyStroke_l:KeyStroke = KeyStroke_S.getKeyStroke(nextKey.intValue(), 0)
            Local keyChar:Int = KeyStrokeMap_S.getChar(keyStroke_l)
            defaultComboBoxModel_l.addElement(Chr(keyChar))
                index :+ 1
            Wend
        End If
        Return defaultComboBoxModel_l
    End Function
End Type


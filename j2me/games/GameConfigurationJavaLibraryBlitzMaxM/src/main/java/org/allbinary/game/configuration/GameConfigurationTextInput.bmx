' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses StdUtil ABHashtable StringUtil TextField

Type GameConfigurationTextInput Extends JObject
    Field label_GameConfigurationTextInput:String
    Field text_GameConfigurationTextInput:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameConfigurationTextInput()
        Self.label_GameConfigurationTextInput = StringUtil_S.getInstance().EMPTY_STRING
        Self.text_GameConfigurationTextInput = StringUtil_S.getInstance().EMPTY_STRING
    End Method
    

    Method jinit_GameConfigurationTextInput:GameConfigurationTextInput(label:String, text:String)
        Self.jfields_GameConfigurationTextInput()
        Self.setText(text)
        Self.setLabel(label)
        GameConfigurationTextInput_S.jc().hashtable_t.put(Self.getLabel(), Self)
        Return Self
    End Method
    

    Method setText(text:String)
        Self.text_GameConfigurationTextInput = text
    End Method
    

    Method getText:String()
        Return Self.text_GameConfigurationTextInput
    End Method
    

    Method setLabel(label:String)
        Self.label_GameConfigurationTextInput = label
    End Method
    

    Method getLabel:String()
        Return Self.label_GameConfigurationTextInput
    End Method
End Type

Type GameConfigurationTextInput_S
    Global jinst:GameConfigurationTextInput_S
    Field hashtable_t:ABHashtable
    Field SIMULATOR_IP:GameConfigurationTextInput
    Field SIMULATOR_PORT:GameConfigurationTextInput

    Function jc:GameConfigurationTextInput_S()
        If jinst = Null Then
            jinst = New GameConfigurationTextInput_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashtable_t = StdUtil_S.getInstance().createHashtable()
        Self.SIMULATOR_IP = New GameConfigurationTextInput.jinit_GameConfigurationTextInput("IP: ", "192.168.1.3")
        Self.SIMULATOR_PORT = New GameConfigurationTextInput.jinit_GameConfigurationTextInput("Port: ", "8010")
    End Method
    

    Function update(textField_l:TextField)
        Local anyType:Object = textField_l.getLabel()
        Local gameConfigurationTextInput_l:GameConfigurationTextInput = GameConfigurationTextInput(GameConfigurationTextInput_S.jc().hashtable_t.get(anyType))
        gameConfigurationTextInput_l.setText(textField_l.getString())
    End Function
    

    Function getHashtable:ABHashtable()
        Return GameConfigurationTextInput_S.jc().hashtable_t
    End Function
End Type


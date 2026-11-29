' Generated Code Do Not Modify
' package org.allbinary.game.configuration
' juses BasicArrayList ABHashtable BasicArrayListD StdUtil GameConfiguration

Type GameConfigurationSingleton Extends JObject
    Field list_GameConfigurationSingleton:BasicArrayList
    Field hashtable_GameConfigurationSingleton:ABHashtable
    

    Method jinit_GameConfigurationSingleton:GameConfigurationSingleton()
        Self.list_GameConfigurationSingleton = New BasicArrayListD.jinit_BasicArrayListD()
        Self.hashtable_GameConfigurationSingleton = StdUtil_S.getInstance().createHashtable()
        Return Self
    End Method
    

    Method getInstanceByName:GameConfiguration(name:String)
        Return GameConfiguration(Self.hashtable_GameConfigurationSingleton.get(name))
    End Method
    

    Method getOptionsBasicArrayList:BasicArrayList()
        Return Self.list_GameConfigurationSingleton
    End Method
    

    Method add(gameConfiguration_l:GameConfiguration)
        Self.list_GameConfigurationSingleton.add(gameConfiguration_l)
    End Method
    

    Method getHashtable:ABHashtable()
        Return Self.hashtable_GameConfigurationSingleton
    End Method
End Type

Type GameConfigurationSingleton_S
    Global jinst:GameConfigurationSingleton_S
    Field SINGLETON:GameConfigurationSingleton

    Function jc:GameConfigurationSingleton_S()
        If jinst = Null Then
            jinst = New GameConfigurationSingleton_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.SINGLETON = New GameConfigurationSingleton.jinit_GameConfigurationSingleton()
    End Method
    

    Function getInstance:GameConfigurationSingleton()
        Return GameConfigurationSingleton_S.jc().SINGLETON
    End Function
End Type


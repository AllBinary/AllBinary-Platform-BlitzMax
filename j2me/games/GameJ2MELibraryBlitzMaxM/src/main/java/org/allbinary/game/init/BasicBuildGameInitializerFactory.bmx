' Generated Code Do Not Modify
' package org.allbinary.game.init
' juses GameInitializationInterfaceFactoryInterface BaseGameInitialization GameInitializationInterface

Type BasicBuildGameInitializerFactory Extends JObject Implements GameInitializationInterfaceFactoryInterface

    Method jinit_BasicBuildGameInitializerFactory:BasicBuildGameInitializerFactory()
        Return Self
    End Method
    

    Method getInstance:GameInitializationInterface()
        Return BaseGameInitialization_S.jc().NULL_BASE_GAME_INITIALIZATION
    End Method
End Type

Type BasicBuildGameInitializerFactory_S
    Global jinst:BasicBuildGameInitializerFactory_S
    Field NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY:BasicBuildGameInitializerFactory

    Function jc:BasicBuildGameInitializerFactory_S()
        If jinst = Null Then
            jinst = New BasicBuildGameInitializerFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_BASE_BUILD_GMAE_INITIALIZER_FACTORY = New BasicBuildGameInitializerFactory.jinit_BasicBuildGameInitializerFactory()
    End Method
End Type


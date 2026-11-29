' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses GameFeature Feature

Type GameFeatureFactory Extends JObject
    Field SOUND:GameFeature
    Field MUSIC:GameFeature
    Field SCREEN_SHAKE:Feature
    Field POST_IMAGE_LOADING_MODIFICATION:Feature
    Field HEALTH_BARS:GameFeature
    Field DAMAGE_FLOATERS:GameFeature
    Field GAME_INPUT_LAYER_PROCESSOR:GameFeature
    Field ARTIFICIAL_INTELLEGENCE_PROCESSOR:GameFeature
    Field COLLIDABLE_INTERFACE_LAYER_PROCESSOR:GameFeature
    Field TICKABLE_LAYER_PROCESSOR:GameFeature
    Field CHEATING:GameFeature
    Field DROPPED_ITEMS:GameFeature
    Field DROPPED_ITEMS_FROM_DEATH:GameFeature
    Field TEST_DESTROYED_LAYER_PROCESSOR:GameFeature
    Field COLLISIONS_WITH_SOURCE:GameFeature
    Field COLLISIONS_FORCED_TWO_DIMENSIONAL:GameFeature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_GameFeatureFactory()
        Self.SOUND = New GameFeature.jinit_GameFeature("Sound")
        Self.MUSIC = New GameFeature.jinit_GameFeature("Music")
        Self.SCREEN_SHAKE = New Feature.jinit_Feature("Screen Shake")
        Self.POST_IMAGE_LOADING_MODIFICATION = New Feature.jinit_Feature("Post Image Loading Modification (Scaling, Rotation, or Other)")
        Self.HEALTH_BARS = New GameFeature.jinit_GameFeature("Health Bars")
        Self.DAMAGE_FLOATERS = New GameFeature.jinit_GameFeature("Damage Floaters")
        Self.GAME_INPUT_LAYER_PROCESSOR = New GameFeature.jinit_GameFeature("Game Input Layer Processor")
        Self.ARTIFICIAL_INTELLEGENCE_PROCESSOR = New GameFeature.jinit_GameFeature("Artificial Intelligence Layer Processor")
        Self.COLLIDABLE_INTERFACE_LAYER_PROCESSOR = New GameFeature.jinit_GameFeature("Collidable Interface Layer Processor")
        Self.TICKABLE_LAYER_PROCESSOR = New GameFeature.jinit_GameFeature("Tickable Layer Processor")
        Self.CHEATING = New GameFeature.jinit_GameFeature("Cheating")
        Self.DROPPED_ITEMS = New GameFeature.jinit_GameFeature("Drops")
        Self.DROPPED_ITEMS_FROM_DEATH = New GameFeature.jinit_GameFeature("Drops from Dead")
        Self.TEST_DESTROYED_LAYER_PROCESSOR = New GameFeature.jinit_GameFeature("Destroyed Layer Processor")
        Self.COLLISIONS_WITH_SOURCE = New GameFeature.jinit_GameFeature("Allow Collisions With Source")
        Self.COLLISIONS_FORCED_TWO_DIMENSIONAL = New GameFeature.jinit_GameFeature("Collisions Forced Two Dimensional")
    End Method
    

    Method jinit_GameFeatureFactory:GameFeatureFactory()
        Self.jfields_GameFeatureFactory()
        Return Self
    End Method
End Type

Type GameFeatureFactory_S
    Global jinst:GameFeatureFactory_S
    Field instance:GameFeatureFactory

    Function jc:GameFeatureFactory_S()
        If jinst = Null Then
            jinst = New GameFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New GameFeatureFactory.jinit_GameFeatureFactory()
    End Method
    

    Function getInstance:GameFeatureFactory()
        Return GameFeatureFactory_S.jc().instance
    End Function
End Type


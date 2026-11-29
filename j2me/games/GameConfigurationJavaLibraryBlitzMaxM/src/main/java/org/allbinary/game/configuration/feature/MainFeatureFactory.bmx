' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses Feature

Type MainFeatureFactory Extends JObject
    Field FULL_SCREEN:Feature
    Field TITLE_BAR:Feature
    Field STATIC:Feature
    Field LOAD_ONDEMAND:Feature
    Field LOAD_ALL:Feature

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_MainFeatureFactory()
        Self.FULL_SCREEN = New Feature.jinit_Feature("Full Screen")
        Self.TITLE_BAR = New Feature.jinit_Feature("Title Bar")
        Self.STATIC = New Feature.jinit_Feature("Static Dependent Feature")
        Self.LOAD_ONDEMAND = New Feature.jinit_Feature("Load OnDemand")
        Self.LOAD_ALL = New Feature.jinit_Feature("Load All")
    End Method

    Method jinit_MainFeatureFactory:MainFeatureFactory()
        Self.jfields_MainFeatureFactory()
        Return Self
    End Method
End Type

Type MainFeatureFactory_S
    Global jinst:MainFeatureFactory_S
    Field instance:MainFeatureFactory

    Function jc:MainFeatureFactory_S()
        If jinst = Null Then
            jinst = New MainFeatureFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New MainFeatureFactory.jinit_MainFeatureFactory()
    End Method
    

    Function getInstance:MainFeatureFactory()
        Return MainFeatureFactory_S.jc().instance
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.game.layer.building
' juses BuildingLayer NullPaintable Paintable DamageFloaters Features GameFeatureFactory PtsDamageFloaters HealthBar HealthBarTwodAnimation AllBinaryLayer BasicHudFactory Exception StdUtil ABHashtable TrackingEvent

Type BuildingPropertiesFactory Extends JObject
    Field damageFloatersPaintableInterface:Paintable

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BuildingPropertiesFactory()
        Self.damageFloatersPaintableInterface = NullPaintable_S.getInstance()
    End Method

    Method jinit_BuildingPropertiesFactory:BuildingPropertiesFactory()
        Self.jfields_BuildingPropertiesFactory()
        Return Self
    End Method
    

    Method getEfficiencyPerLevel:Int(buildingLayer_l:BuildingLayer)
        Return ((10000 / JR.nzI(buildingLayer_l.getMaxLevel())) + (10000 Mod JR.nzI(buildingLayer_l.getMaxLevel())))
    End Method
    

    Method getDamageFloaters:DamageFloaters(buildingLayer_l:BuildingLayer)
        Local damageFloaters_l:DamageFloaters = DamageFloaters_S.getInstance()
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().DAMAGE_FLOATERS) Then
            damageFloaters_l = New PtsDamageFloaters.jinit_PtsDamageFloaters(buildingLayer_l)
            Self.damageFloatersPaintableInterface = damageFloaters_l
        Else
            damageFloaters_l = New DamageFloaters.jinit_DamageFloaters()
        End If
        Return damageFloaters_l
    End Method
    

    Method getHealthBar:Paintable(buildingLayer_l:BuildingLayer)
        Local healthBar_l:Paintable = NullPaintable_S.getInstance()
        If Features_S.getInstance().isFeature(GameFeatureFactory_S.getInstance().HEALTH_BARS) Then
            Local jhaN78401:Health = buildingLayer_l.getHealthInterface(); healthBar_l = New HealthBar.jinit_HealthBar(buildingLayer_l, jhaN78401, New HealthBarTwodAnimation.jinit_HealthBarTwodAnimation(jcast_BuildingPropertiesFactory_allbinarylayer(buildingLayer_l), BasicHudFactory_S.getInstance().BOTTOMLEFT), -1)
        End If
        Return healthBar_l
    End Method
    

    Method getHashtable:ABHashtable()
        Return StdUtil_S.getInstance().createHashtable()
    End Method
    

    Method getTrackingEvent:TrackingEvent(buildingLayer_l:BuildingLayer)
        Return New TrackingEvent.jinit_TrackingEvent(buildingLayer_l)
    End Method
End Type

Type BuildingPropertiesFactory_S
    Global jinst:BuildingPropertiesFactory_S
    Field instance:BuildingPropertiesFactory

    Function jc:BuildingPropertiesFactory_S()
        If jinst = Null Then
            jinst = New BuildingPropertiesFactory_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.instance = New BuildingPropertiesFactory.jinit_BuildingPropertiesFactory()
    End Method
    

    Function getInstance:BuildingPropertiesFactory()
        Return BuildingPropertiesFactory_S.jc().instance
    End Function
End Type

Function jcast_BuildingPropertiesFactory_allbinarylayer:AllBinaryLayer(o:Object)
    Return AllBinaryLayer(o)
End Function


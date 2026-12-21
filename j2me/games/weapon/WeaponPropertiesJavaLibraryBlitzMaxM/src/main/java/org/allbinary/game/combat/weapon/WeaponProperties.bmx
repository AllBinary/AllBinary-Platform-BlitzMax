' Generated Code Do Not Modify
' package org.allbinary.game.combat.weapon
' juses SimpleWeaponProperties BasicDecimal CommonStrings PreLogUtil StringMaker CommonSeps

Type WeaponProperties Extends SimpleWeaponProperties
    Field reloadTime_WeaponProperties:Long
    Field targetingTime_WeaponProperties:Long
    Field speed_WeaponProperties:BasicDecimal
    Field MAX_WeaponProperties:Long
    Field ZERO_WeaponProperties:Int

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_WeaponProperties()
        Self.speed_WeaponProperties = BasicDecimal_S.jc().ZERO_BIGDECIMAL
        Self.MAX_WeaponProperties = 10240:Long
        Self.ZERO_WeaponProperties = 0
    End Method
    

    Method jinit_WeaponProperties:WeaponProperties(reloadTime:Long, targetingTime:Long, speed:Long, damage:Int, dissipation:Int)
        Self.jinit_SimpleWeaponProperties()
        Self.jfields_WeaponProperties()
        If ((speed < Self.MAX_WeaponProperties) And (speed <> 0:Long)) And (Not WeaponProperties_S.jc().messageSent) Then
            Local MESSAGE:String = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: "
            Local commonStrings_l:CommonStrings = CommonStrings_S.getInstance()
            PreLogUtil_S.put(New StringMaker.jinit_StringMaker().append(MESSAGE).appendlong(speed).toString(), Self, commonStrings_l.CONSTRUCTOR_t)
            WeaponProperties_S.jc().messageSent = True
        End If
        Self.setReloadTime(reloadTime)
        Self.setTargetingTime(targetingTime)
        Self.setDamage(damage)
        Self.setDissipation(dissipation)
        Self.setSpeed(New BasicDecimal.jinit_BasicDecimal(speed))
        If dissipation <> Self.ZERO_WeaponProperties Then
            Local unscaledDamage:Long = Self.speed_WeaponProperties.getUnscaled() * Long(damage)
            Local scaledDissipation:Int = dissipation * Self.speed_WeaponProperties.getScaledFactorValue()
            Local value:Long = (unscaledDamage / JR.nzL(Long(scaledDissipation)))
            Self.setRange(Int((value * 9:Long)) / 10)
        End If
        Return Self
    End Method
    

    Method setReloadTime(reloadTime:Long)
        Self.reloadTime_WeaponProperties = reloadTime
    End Method
    

    Method getReloadTime:Long()
        Return Self.reloadTime_WeaponProperties
    End Method
    

    Method setTargetingTime(targetingTime:Long)
        Self.targetingTime_WeaponProperties = targetingTime
    End Method
    

    Method getTargetingTime:Long()
        Return Self.targetingTime_WeaponProperties
    End Method
    

    Method getSpeed:BasicDecimal()
        Return Self.speed_WeaponProperties
    End Method
    

    Method setSpeed(speed:BasicDecimal)
        Self.speed_WeaponProperties = speed
    End Method
    

    Method getDamageI:Int(range:Int)
        Return (Self.getDamage() - ((Self.getDissipation() * range) / JR.nzI(Self.speed_WeaponProperties.getScaled())))
    End Method
    

    Method toStringArray:String[]()
        Local index:Int = 0
        Local stringArray:String[] = New String[3]
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        JR.asetO(stringArray, JR.postAddI(index, 1), stringBuffer.append(WeaponProperties_S.jc().DAMAGE).appendint(Self.getDamage()).toString())
        stringBuffer.delete_(0, stringBuffer.length())
        JR.asetO(stringArray, JR.postAddI(index, 1), stringBuffer.append(WeaponProperties_S.jc().RANGE).appendint(Self.getRange()).toString())
        stringBuffer.delete_(0, stringBuffer.length())
        JR.asetO(stringArray, JR.postAddI(index, 1), stringBuffer.append(WeaponProperties_S.jc().RELOAD).appendlong(Self.getReloadTime()).toString())
        Return stringArray
    End Method
    

    Method toString:String()
        Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
        stringBuffer.append(WeaponProperties_S.jc().DAMAGE).appendint(Self.getDamage())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(WeaponProperties_S.jc().RANGE).appendint(Self.getRange())
        stringBuffer.append(CommonSeps_S.getInstance().SPACE)
        stringBuffer.append(WeaponProperties_S.jc().RELOAD).appendlong(Self.getReloadTime())
        Return stringBuffer.toString()
    End Method
End Type

Type WeaponProperties_S
    Global jinst:WeaponProperties_S
    Field NULL_WEAPON_PROPERTIES:WeaponProperties
    Field messageSent:Int
    Field DAMAGE:String
    Field RANGE:String
    Field RELOAD:String

    Function jc:WeaponProperties_S()
        If jinst = Null Then
            jinst = New WeaponProperties_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_WEAPON_PROPERTIES = New WeaponProperties.jinit_WeaponProperties(0:Long, 0:Long, 0:Long, 0, JR.toShort(Int(0)))
        Self.messageSent = False
        Self.DAMAGE = "Damage: "
        Self.RANGE = "Range: "
        Self.RELOAD = "Reload: "
    End Method
End Type


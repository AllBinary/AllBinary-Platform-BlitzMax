' Generated Code Do Not Modify
' package org.allbinary.game.configuration.feature
' juses StdUtil ABHashtable ChangedGameFeatureListener

Type Feature Extends JObject
    Field name_Feature:String
    

    Method jinit_Feature:Feature(name:String)
        Self.name_Feature = name
        Feature_S.add(name, Self)
        ChangedGameFeatureListener_S.getInstance().add(Self)
        Return Self
    End Method
    

    Method toString:String()
        Return Self.getName()
    End Method
    

    Method getName:String()
        Return Self.name_Feature
    End Method
End Type

Type Feature_S
    Global jinst:Feature_S
    Field hashtable_t:ABHashtable

    Function jc:Feature_S()
        If jinst = Null Then
            jinst = New Feature_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.hashtable_t = StdUtil_S.getInstance().createHashtable()
    End Method
    

    Function getInstance:Feature(name:String)
        Return Feature(Feature_S.jc().hashtable_t.get(name))
    End Function
    

    Function add(name:String, gameFeature:Feature)
        Feature_S.jc().hashtable_t.put(name, gameFeature)
    End Function
End Type


' Generated Code Do Not Modify
' package org.allbinary.android
' juses Parcelable RuntimeException Parcel

Type NullParcelable Extends JObject Implements Parcelable

    Method jinit_NullParcelable:NullParcelable()
        Return Self
    End Method
    

    Method describeContents:Int()
        Throw New RuntimeException.jinit_RuntimeException()
    End Method
    

    Method writeToParcel(dest:Parcel, flags:Int)
    End Method
End Type

Type NullParcelable_S
    Global jinst:NullParcelable_S
    Field NULL_PARCELABLE:NullParcelable

    Function jc:NullParcelable_S()
        If jinst = Null Then
            jinst = New NullParcelable_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_PARCELABLE = New NullParcelable.jinit_NullParcelable()
    End Method
End Type


' Generated Code Do Not Modify
' package org.allbinary.android
' juses View Activity ViewGroup

Type ViewSwapper Extends JObject
    Field rootViewId_ViewSwapper:Int
    Field activity_ViewSwapper_t:Activity
    Field currentMainViewId_ViewSwapper:Int
    Field mainViewArray_ViewSwapper:View[]
    Field topViewArray_ViewSwapper:View[]

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_ViewSwapper()
        Self.currentMainViewId_ViewSwapper = -1
        Self.mainViewArray_ViewSwapper = ViewSwapper_S.jc().NULL_VIEW_ARRAY
        Self.topViewArray_ViewSwapper = ViewSwapper_S.jc().NULL_VIEW_ARRAY
    End Method
    

    Method jinit_ViewSwapper:ViewSwapper(activity_l:Activity, rootViewId:Int)
        Self.jfields_ViewSwapper()
        Self.activity_ViewSwapper_t = activity_l
        Self.rootViewId_ViewSwapper = rootViewId
        Return Self
    End Method
    

    Method setMainViews(viewArray:View[])
        Self.mainViewArray_ViewSwapper = viewArray
    End Method
    

    Method setTopViewArray(topViewArray:View[])
        Self.topViewArray_ViewSwapper = topViewArray
    End Method
    

    Method setMainView(id:Int)
        Local viewGroup_l:ViewGroup = ViewGroup(Self.activity_ViewSwapper_t.findViewById(Self.rootViewId_ViewSwapper))
        If id <> Self.currentMainViewId_ViewSwapper Then
            If 1 Then
                Local index:Int = 0
                #jl1
                While index < Self.topViewArray_ViewSwapper.Length
                viewGroup_l.removeView(Self.topViewArray_ViewSwapper[index])
                    index :+ 1
                Wend
            End If
            If 1 Then
                Local index:Int = 0
                #jl2
                While index < Self.mainViewArray_ViewSwapper.Length
                If id <> Self.mainViewArray_ViewSwapper[index].getId() Then
                    viewGroup_l.removeView(Self.mainViewArray_ViewSwapper[index])
                End If
                    index :+ 1
                Wend
            End If
            If 1 Then
                Local index:Int = 0
                #jl3
                While index < Self.mainViewArray_ViewSwapper.Length
                If id = Self.mainViewArray_ViewSwapper[index].getId() Then
                    viewGroup_l.addView(Self.mainViewArray_ViewSwapper[index])
                    Self.currentMainViewId_ViewSwapper = id
                End If
                    index :+ 1
                Wend
            End If
            If 1 Then
                Local index:Int = 0
                #jl4
                While index < Self.topViewArray_ViewSwapper.Length
                viewGroup_l.addView(Self.topViewArray_ViewSwapper[index])
                    index :+ 1
                Wend
            End If
        End If
    End Method
End Type

Type ViewSwapper_S
    Global jinst:ViewSwapper_S
    Field NULL_VIEW_ARRAY:View[]

    Function jc:ViewSwapper_S()
        If jinst = Null Then
            jinst = New ViewSwapper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
        Self.NULL_VIEW_ARRAY = New View[0]
    End Method
End Type


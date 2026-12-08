/-!
# Spec: whoever sees a post also sees its photo

Failure mode: the assumptions contain the conclusion, in its smallest form. The
conclusion repeats a hypothesis word for word, so the theorem is a tautology.
-/

namespace Foolproof.PostPhotoVisibility

structure Feed where
  posts  : List String
  photos : List String

-- Intent: whoever sees a post also sees its photo.
theorem post_implies_photo (f : Feed) (id : String) :
    id ∈ f.posts → id ∈ f.posts :=   -- typo: f.photos
  fun h => h

end Foolproof.PostPhotoVisibility

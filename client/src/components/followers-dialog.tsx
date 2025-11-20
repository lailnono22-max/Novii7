import { Dialog, DialogContent, DialogHeader, DialogTitle } from "@/components/ui/dialog";
import { Avatar, AvatarImage, AvatarFallback } from "@/components/ui/avatar";
import { Button } from "@/components/ui/button";
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs";
import { ScrollArea } from "@/components/ui/scroll-area";
import { Loader2 } from "lucide-react";
import { Link } from "wouter";
import { useFollowers, useFollowing, useToggleFollow } from "@/hooks/use-data";
import { useLanguage } from "@/lib/language-context";
import { cn } from "@/lib/utils";
import type { Profile } from "@/lib/api";

interface FollowersDialogProps {
  open: boolean;
  onOpenChange: (open: boolean) => void;
  userId: string;
  username: string;
  initialTab?: "followers" | "following";
  currentUserId?: string;
}

export function FollowersDialog({ 
  open, 
  onOpenChange, 
  userId, 
  username,
  initialTab = "followers",
  currentUserId 
}: FollowersDialogProps) {
  const { direction } = useLanguage();
  const isRTL = direction === "rtl";
  
  const { data: followers = [], isLoading: loadingFollowers } = useFollowers(userId);
  const { data: following = [], isLoading: loadingFollowing } = useFollowing(userId);
  const toggleFollow = useToggleFollow();

  const handleFollowClick = (targetUserId: string) => {
    toggleFollow.mutate(targetUserId);
  };

  const UserListItem = ({ user, showFollowButton }: { user: Profile; showFollowButton: boolean }) => {
    const isCurrentUser = currentUserId === user.id;
    
    return (
      <div className={cn(
        "flex items-center justify-between p-3 hover:bg-accent rounded-lg transition-colors",
        isRTL && "flex-row-reverse"
      )}>
        <Link href={`/user?id=${user.id}`} className="flex items-center gap-3 flex-1 min-w-0">
          <Avatar className="w-12 h-12">
            <AvatarImage src={user.avatar_url || `https://api.dicebear.com/7.x/avataaars/svg?seed=${user.username}`} />
            <AvatarFallback>{user.username?.[0]?.toUpperCase()}</AvatarFallback>
          </Avatar>
          <div className="flex flex-col min-w-0">
            <div className="flex items-center gap-2">
              <span className="font-semibold text-sm truncate">{user.username}</span>
              {user.is_verified && (
                <svg className="w-4 h-4 text-primary" viewBox="0 0 24 24" fill="currentColor">
                  <path d="M9 16.17L4.83 12l-1.42 1.41L9 19 21 7l-1.41-1.41z"/>
                </svg>
              )}
            </div>
            {user.full_name && (
              <span className="text-xs text-muted-foreground truncate">{user.full_name}</span>
            )}
          </div>
        </Link>
        
        {showFollowButton && !isCurrentUser && (
          <Button
            size="sm"
            variant={user.is_following ? "outline" : "default"}
            onClick={() => handleFollowClick(user.id)}
            disabled={toggleFollow.isPending}
            className="h-8 px-4 text-xs font-bold"
          >
            {user.is_following ? (isRTL ? "إلغاء المتابعة" : "Following") : (isRTL ? "متابعة" : "Follow")}
          </Button>
        )}
      </div>
    );
  };

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="sm:max-w-[425px]" dir={direction}>
        <DialogHeader>
          <DialogTitle className={cn(isRTL && "text-right")}>
            {username}
          </DialogTitle>
        </DialogHeader>
        
        <Tabs defaultValue={initialTab} className="w-full">
          <TabsList className="grid w-full grid-cols-2">
            <TabsTrigger value="followers">
              {isRTL ? "المتابعون" : "Followers"}
              <span className="ml-2 text-xs text-muted-foreground">
                {followers.length}
              </span>
            </TabsTrigger>
            <TabsTrigger value="following">
              {isRTL ? "المتابَعون" : "Following"}
              <span className="ml-2 text-xs text-muted-foreground">
                {following.length}
              </span>
            </TabsTrigger>
          </TabsList>
          
          <TabsContent value="followers" className="mt-4">
            <ScrollArea className="h-[400px] pr-4">
              {loadingFollowers ? (
                <div className="flex items-center justify-center py-10">
                  <Loader2 className="w-6 h-6 animate-spin text-primary" />
                </div>
              ) : followers.length === 0 ? (
                <div className="text-center py-10 text-muted-foreground">
                  {isRTL ? "لا يوجد متابعون بعد" : "No followers yet"}
                </div>
              ) : (
                <div className="space-y-2">
                  {followers.map((follower) => (
                    <UserListItem 
                      key={follower.id} 
                      user={follower} 
                      showFollowButton={currentUserId !== userId}
                    />
                  ))}
                </div>
              )}
            </ScrollArea>
          </TabsContent>
          
          <TabsContent value="following" className="mt-4">
            <ScrollArea className="h-[400px] pr-4">
              {loadingFollowing ? (
                <div className="flex items-center justify-center py-10">
                  <Loader2 className="w-6 h-6 animate-spin text-primary" />
                </div>
              ) : following.length === 0 ? (
                <div className="text-center py-10 text-muted-foreground">
                  {isRTL ? "لا يتابع أحداً بعد" : "Not following anyone yet"}
                </div>
              ) : (
                <div className="space-y-2">
                  {following.map((followedUser) => (
                    <UserListItem 
                      key={followedUser.id} 
                      user={followedUser} 
                      showFollowButton={currentUserId !== userId}
                    />
                  ))}
                </div>
              )}
            </ScrollArea>
          </TabsContent>
        </Tabs>
      </DialogContent>
    </Dialog>
  );
}

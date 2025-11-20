import Layout from "@/components/layout";
import { Heart, MessageCircle, UserPlus, Loader2 } from "lucide-react";
import { Avatar, AvatarFallback, AvatarImage } from "@/components/ui/avatar";
import { Button } from "@/components/ui/button";
import { useLanguage } from "@/lib/language-context";
import { getTranslation } from "@/lib/translations";
import { Link } from "wouter";
import { useNotifications, useMarkNotificationAsRead } from "@/hooks/use-data";
import { formatDistanceToNow } from "date-fns";
import { ar } from "date-fns/locale";
import { cn } from "@/lib/utils";

export default function Notifications() {
  const { language } = useLanguage();
  const t = getTranslation(language.code).notifications;
  const { data: notifications, isLoading } = useNotifications();
  const markAsRead = useMarkNotificationAsRead();

  const handleNotificationClick = (notificationId: string, isRead: boolean) => {
    if (!isRead) {
      markAsRead.mutate(notificationId);
    }
  };

  if (isLoading) {
    return (
      <Layout>
        <div className="w-full min-h-screen bg-background p-4 md:p-8 max-w-2xl mx-auto flex items-center justify-center">
          <Loader2 className="w-8 h-8 animate-spin text-primary" />
        </div>
      </Layout>
    );
  }

  const unreadNotifications = notifications?.filter(n => !n.is_read) || [];
  const readNotifications = notifications?.filter(n => n.is_read) || [];

  return (
    <Layout>
      <div className="w-full min-h-screen bg-background p-4 md:p-8 max-w-2xl mx-auto">
        <h1 className="text-2xl font-bold mb-6">{t.title}</h1>

        {notifications && notifications.length === 0 ? (
          <div className="text-center py-20">
            <Heart className="w-16 h-16 mx-auto mb-4 text-muted-foreground/30" />
            <p className="text-muted-foreground">{language.code === 'ar' ? 'لا توجد إشعارات بعد' : 'No notifications yet'}</p>
          </div>
        ) : (
          <div className="space-y-6">
            {/* Unread Notifications */}
            {unreadNotifications.length > 0 && (
              <div>
                <h2 className="font-bold text-base mb-4 px-2">{language.code === 'ar' ? 'جديدة' : 'New'}</h2>
                <div className="space-y-2">
                  {unreadNotifications.map((notif) => (
                    <NotificationItem 
                      key={notif.id} 
                      notif={notif} 
                      t={t} 
                      language={language.code}
                      onRead={handleNotificationClick}
                    />
                  ))}
                </div>
              </div>
            )}

            {/* Read Notifications */}
            {readNotifications.length > 0 && (
              <div>
                <h2 className="font-bold text-base mb-4 px-2 border-t border-border pt-4">
                  {language.code === 'ar' ? 'مقروءة' : 'Earlier'}
                </h2>
                <div className="space-y-2">
                  {readNotifications.map((notif) => (
                    <NotificationItem 
                      key={notif.id} 
                      notif={notif} 
                      t={t} 
                      language={language.code}
                      onRead={handleNotificationClick}
                    />
                  ))}
                </div>
              </div>
            )}
          </div>
        )}
      </div>
    </Layout>
  );
}

function NotificationItem({ 
  notif, 
  t, 
  language, 
  onRead 
}: { 
  notif: any; 
  t: any; 
  language: string;
  onRead: (id: string, isRead: boolean) => void;
}) {
  const actor = notif.actor;
  const timeAgo = formatDistanceToNow(new Date(notif.created_at), { 
    addSuffix: true, 
    locale: language === 'ar' ? ar : undefined 
  });

  const handleClick = () => {
    onRead(notif.id, notif.is_read);
  };

  const getNotificationIcon = () => {
    switch (notif.type) {
      case 'like':
        return <div className="bg-red-500 rounded-full p-1"><Heart className="w-3 h-3 text-white fill-white" /></div>;
      case 'comment':
        return <div className="bg-blue-500 rounded-full p-1"><MessageCircle className="w-3 h-3 text-white fill-white" /></div>;
      case 'follow':
        return <div className="bg-purple-500 rounded-full p-1"><UserPlus className="w-3 h-3 text-white" /></div>;
      case 'mention':
        return <div className="bg-green-500 rounded-full p-1"><MessageCircle className="w-3 h-3 text-white fill-white" /></div>;
      default:
        return <div className="bg-primary rounded-full p-1"><Heart className="w-3 h-3 text-white fill-white" /></div>;
    }
  };

  const getNotificationContent = () => {
    switch (notif.type) {
      case 'like':
        return language === 'ar' ? 'أعجب بمنشورك' : 'liked your post';
      case 'comment':
        return language === 'ar' ? 'علق على منشورك' : 'commented on your post';
      case 'follow':
        return language === 'ar' ? 'بدأ في متابعتك' : 'started following you';
      case 'mention':
        return language === 'ar' ? 'ذكرك في تعليق' : 'mentioned you in a comment';
      default:
        return notif.content || '';
    }
  };

  return (
    <div 
      onClick={handleClick}
      className={cn(
        "flex items-center justify-between p-2 hover:bg-accent/50 rounded-xl transition-colors cursor-pointer relative",
        !notif.is_read && "bg-primary/5"
      )}
    >
      {/* Unread indicator */}
      {!notif.is_read && (
        <div className="absolute left-0 top-1/2 -translate-y-1/2 w-2 h-2 bg-primary rounded-full" />
      )}
      
      <div className={cn("flex items-center gap-3", !notif.is_read && "ml-4")}>
        <Link href={`/user?id=${actor?.id}`} className="relative hover:opacity-80 transition-opacity">
          <Avatar className="w-11 h-11">
            <AvatarImage src={actor?.avatar_url || `https://api.dicebear.com/7.x/avataaars/svg?seed=${actor?.username}`} />
            <AvatarFallback>{actor?.username?.[0]?.toUpperCase() || 'U'}</AvatarFallback>
          </Avatar>
          <div className="absolute -bottom-1 -right-1 bg-background rounded-full p-0.5">
            {getNotificationIcon()}
          </div>
        </Link>
        <div className="text-sm leading-snug">
          <Link href={`/user?id=${actor?.id}`} className="font-bold mr-1 hover:opacity-80 transition-opacity">
            {actor?.username || 'مستخدم'}
          </Link>
          <span className="text-foreground/80">{getNotificationContent()}</span>
          <span className="text-muted-foreground text-xs ml-2">{timeAgo}</span>
        </div>
      </div>

      {notif.type === 'follow' ? (
        <Button size="sm" className="h-8 px-4 text-xs font-bold">{t.follow_back}</Button>
      ) : notif.post_id ? (
        <div className="w-10 h-10 bg-muted rounded-md overflow-hidden">
          {/* Placeholder for post image */}
          <div className="w-full h-full bg-gradient-to-br from-primary/20 to-purple-500/20" />
        </div>
      ) : null}
    </div>
  );
}

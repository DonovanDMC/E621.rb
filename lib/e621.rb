# frozen_string_literal: true
# typed: strict

require("e621_openapi")
require("sorbet-runtime")
require("zeitwerk")

# Loaded eagerly (rather than left to Zeitwerk) because Bundler's gemspec evaluation already
# requires version.rb directly, which predefines E621::Constants before the loader is set up.
require_relative("e621/constants")

loader = Zeitwerk::Loader.for_gem
loader.inflector.inflect({
  "api_key"              => "APIKey",
  "artist_url"           => "ArtistURL",
  "db_export"            => "DBExport",
  "db_exports"           => "DBExports",
  "dmail"                => "DMail",
  "dmails"               => "DMails",
  "dtext"                => "DText",
  "ip_ban"               => "IPBan",
  "iqdb_post"            => "IQDBPost",
  "oauth_callback_error" => "OAuthCallbackError",
  "oauth_client"         => "OAuthClient",
  "staff_automod_dmails" => "StaffAutomodDMails",
  "staff_dmails"         => "StaffDMails",
  "upload_url_rule"      => "UploadURLRule",
})
loader.ignore("#{__dir__}/e621/version.rb")
loader.ignore("#{__dir__}/e621/constants.rb")
loader.setup

class E621
  extend(T::Sig)

  sig { returns(Client) }
  attr_reader(:client)

  sig { returns(Options) }
  attr_reader(:options)

  sig { returns(Modules::Appeals) }
  attr_reader(:appeals)

  sig { returns(Modules::ArtistUrls) }
  attr_reader(:artist_urls)

  sig { returns(Modules::ArtistVersions) }
  attr_reader(:artist_versions)

  sig { returns(Modules::Artists) }
  attr_reader(:artists)

  sig { returns(Modules::AvoidPostingVersions) }
  attr_reader(:avoid_posting_versions)

  sig { returns(Modules::AvoidPostings) }
  attr_reader(:avoid_postings)

  sig { returns(Modules::Bans) }
  attr_reader(:bans)

  sig { returns(Modules::Blips) }
  attr_reader(:blips)

  sig { returns(Modules::BulkUpdateRequests) }
  attr_reader(:bulk_update_requests)

  sig { returns(Modules::CommentVotes) }
  attr_reader(:comment_votes)

  sig { returns(Modules::Comments) }
  attr_reader(:comments)

  sig { returns(Modules::DBExports) }
  attr_reader(:db_exports)

  sig { returns(Modules::DMails) }
  attr_reader(:dmails)

  sig { returns(Modules::DoorkeeperOpenidConnectDiscovery) }
  attr_reader(:doorkeeper_openid_connect_discovery)

  sig { returns(Modules::DoorkeeperOpenidConnectUserinfo) }
  attr_reader(:doorkeeper_openid_connect_userinfo)

  sig { returns(Modules::DoorkeeperTokenInfo) }
  attr_reader(:doorkeeper_token_info)

  sig { returns(Modules::DoorkeeperTokens) }
  attr_reader(:doorkeeper_tokens)

  sig { returns(Modules::DText) }
  attr_reader(:dtext)

  sig { returns(Modules::EditHistories) }
  attr_reader(:edit_histories)

  sig { returns(Modules::EmailBlacklists) }
  attr_reader(:email_blacklists)

  sig { returns(Modules::Favorites) }
  attr_reader(:favorites)

  sig { returns(Modules::ForumPostVotes) }
  attr_reader(:forum_post_votes)

  sig { returns(Modules::ForumPosts) }
  attr_reader(:forum_posts)

  sig { returns(Modules::ForumTopics) }
  attr_reader(:forum_topics)

  sig { returns(Modules::Health) }
  attr_reader(:health)

  sig { returns(Modules::HelpPages) }
  attr_reader(:help_pages)

  sig { returns(Modules::IpBans) }
  attr_reader(:ip_bans)

  sig { returns(Modules::IqdbQueries) }
  attr_reader(:iqdb)

  sig { returns(Modules::Mascots) }
  attr_reader(:mascots)

  sig { returns(Modules::ModActions) }
  attr_reader(:mod_actions)

  sig { returns(Modules::NewsUpdates) }
  attr_reader(:news_updates)

  sig { returns(Modules::NoteVersions) }
  attr_reader(:note_versions)

  sig { returns(Modules::Notes) }
  attr_reader(:notes)

  sig { returns(Modules::PoolVersions) }
  attr_reader(:pool_versions)

  sig { returns(Modules::Pools) }
  attr_reader(:pools)

  sig { returns(Modules::Popular) }
  attr_reader(:popular)

  sig { returns(Modules::PostApprovals) }
  attr_reader(:post_approvals)

  sig { returns(Modules::PostDeletions) }
  attr_reader(:post_deletions)

  sig { returns(Modules::PostDisapprovals) }
  attr_reader(:post_disapprovals)

  sig { returns(Modules::PostEvents) }
  attr_reader(:post_events)

  sig { returns(Modules::PostFlags) }
  attr_reader(:post_flags)

  sig { returns(Modules::PostReplacements) }
  attr_reader(:post_replacements)

  sig { returns(Modules::PostSets) }
  attr_reader(:post_sets)

  sig { returns(Modules::PostVersions) }
  attr_reader(:post_versions)

  sig { returns(Modules::PostVotes) }
  attr_reader(:post_votes)

  sig { returns(Modules::Posts) }
  attr_reader(:posts)

  sig { returns(Modules::RailsHealth) }
  attr_reader(:rails_health)

  sig { returns(Modules::RelatedTags) }
  attr_reader(:related_tags)

  sig { returns(Modules::SavedSearches) }
  attr_reader(:saved_searches)

  sig { returns(Modules::SearchTrendBlacklists) }
  attr_reader(:search_trend_blacklists)

  sig { returns(Modules::SearchTrendHourlies) }
  attr_reader(:search_trend_hourlies)

  sig { returns(Modules::SearchTrends) }
  attr_reader(:search_trends)

  sig { returns(Modules::Sessions) }
  attr_reader(:sessions)

  sig { returns(Modules::StaffAutomodDMails) }
  attr_reader(:staff_automod_dmails)

  sig { returns(Modules::StaffDMails) }
  attr_reader(:staff_dmails)

  sig { returns(Modules::StaffExceptionLogs) }
  attr_reader(:staff_exception_logs)

  sig { returns(Modules::StaffFiles) }
  attr_reader(:staff_files)

  sig { returns(Modules::StaffIpAddrs) }
  attr_reader(:staff_ip_addrs)

  sig { returns(Modules::StaffNotes) }
  attr_reader(:staff_notes)

  sig { returns(Modules::StaffReowner) }
  attr_reader(:staff_reowner)

  sig { returns(Modules::StaffStuckDnp) }
  attr_reader(:staff_stuck_dnp)

  sig { returns(Modules::StaffUserAlts) }
  attr_reader(:staff_user_alts)

  sig { returns(Modules::StaffUserCleanups) }
  attr_reader(:staff_user_cleanups)

  sig { returns(Modules::StaffUsers) }
  attr_reader(:staff_users)

  sig { returns(Modules::StaffVoteTrends) }
  attr_reader(:staff_vote_trends)

  sig { returns(Modules::StaffWikiVersions) }
  attr_reader(:staff_wiki_versions)

  sig { returns(Modules::StaffWikis) }
  attr_reader(:staff_wikis)

  sig { returns(Modules::Stats) }
  attr_reader(:stats)

  sig { returns(Modules::TagAliases) }
  attr_reader(:tag_aliases)

  sig { returns(Modules::TagCorrections) }
  attr_reader(:tag_corrections)

  sig { returns(Modules::TagImplications) }
  attr_reader(:tag_implications)

  sig { returns(Modules::TagSubscriptions) }
  attr_reader(:tag_subscriptions)

  sig { returns(Modules::TagTypeVersions) }
  attr_reader(:tag_type_versions)

  sig { returns(Modules::Tags) }
  attr_reader(:tags)

  sig { returns(Modules::Takedowns) }
  attr_reader(:takedowns)

  sig { returns(Modules::Tickets) }
  attr_reader(:tickets)

  sig { returns(Modules::UploadKarmaEvents) }
  attr_reader(:upload_karma_events)

  sig { returns(Modules::UploadUrlRules) }
  attr_reader(:upload_url_rules)

  sig { returns(Modules::UploadWhitelists) }
  attr_reader(:upload_whitelists)

  sig { returns(Modules::Uploads) }
  attr_reader(:uploads)

  sig { returns(Modules::UserFeedbacks) }
  attr_reader(:user_feedbacks)

  sig { returns(Modules::UserNameChangeRequests) }
  attr_reader(:user_name_change_requests)

  sig { returns(Modules::Users) }
  attr_reader(:users)

  sig { returns(Modules::WikiPageVersions) }
  attr_reader(:wiki_page_versions)

  sig { returns(Modules::WikiPages) }
  attr_reader(:wiki_pages)

  # See E621::Options for the options, e.g. E621.new(auth_user: "", auth_key: "").
  # ratelimit and default_post_format can be given as hashes.
  sig { params(options: T.untyped).void }
  def initialize(**options)
    options[:ratelimit] = RatelimitOptions.new(**options[:ratelimit]) if options[:ratelimit].is_a?(Hash)
    options[:default_post_format] = PostFormat.new(**options[:default_post_format]) if options[:default_post_format].is_a?(Hash)
    @options = T.let(T.unsafe(Options).new(**options), Options)
    @client = T.let(Client.new(@options), Client)
    @appeals = T.let(Modules::Appeals.new(self), Modules::Appeals)
    @artist_urls = T.let(Modules::ArtistUrls.new(self), Modules::ArtistUrls)
    @artist_versions = T.let(Modules::ArtistVersions.new(self), Modules::ArtistVersions)
    @artists = T.let(Modules::Artists.new(self), Modules::Artists)
    @avoid_posting_versions = T.let(Modules::AvoidPostingVersions.new(self), Modules::AvoidPostingVersions)
    @avoid_postings = T.let(Modules::AvoidPostings.new(self), Modules::AvoidPostings)
    @bans = T.let(Modules::Bans.new(self), Modules::Bans)
    @blips = T.let(Modules::Blips.new(self), Modules::Blips)
    @bulk_update_requests = T.let(Modules::BulkUpdateRequests.new(self), Modules::BulkUpdateRequests)
    @comment_votes = T.let(Modules::CommentVotes.new(self), Modules::CommentVotes)
    @comments = T.let(Modules::Comments.new(self), Modules::Comments)
    @db_exports = T.let(Modules::DBExports.new(self), Modules::DBExports)
    @dmails = T.let(Modules::DMails.new(self), Modules::DMails)
    @doorkeeper_openid_connect_discovery = T.let(Modules::DoorkeeperOpenidConnectDiscovery.new(self), Modules::DoorkeeperOpenidConnectDiscovery)
    @doorkeeper_openid_connect_userinfo = T.let(Modules::DoorkeeperOpenidConnectUserinfo.new(self), Modules::DoorkeeperOpenidConnectUserinfo)
    @doorkeeper_token_info = T.let(Modules::DoorkeeperTokenInfo.new(self), Modules::DoorkeeperTokenInfo)
    @doorkeeper_tokens = T.let(Modules::DoorkeeperTokens.new(self), Modules::DoorkeeperTokens)
    @dtext = T.let(Modules::DText.new(self), Modules::DText)
    @edit_histories = T.let(Modules::EditHistories.new(self), Modules::EditHistories)
    @email_blacklists = T.let(Modules::EmailBlacklists.new(self), Modules::EmailBlacklists)
    @favorites = T.let(Modules::Favorites.new(self), Modules::Favorites)
    @forum_post_votes = T.let(Modules::ForumPostVotes.new(self), Modules::ForumPostVotes)
    @forum_posts = T.let(Modules::ForumPosts.new(self), Modules::ForumPosts)
    @forum_topics = T.let(Modules::ForumTopics.new(self), Modules::ForumTopics)
    @health = T.let(Modules::Health.new(self), Modules::Health)
    @help_pages = T.let(Modules::HelpPages.new(self), Modules::HelpPages)
    @ip_bans = T.let(Modules::IpBans.new(self), Modules::IpBans)
    @iqdb = T.let(Modules::IqdbQueries.new(self), Modules::IqdbQueries)
    @mascots = T.let(Modules::Mascots.new(self), Modules::Mascots)
    @mod_actions = T.let(Modules::ModActions.new(self), Modules::ModActions)
    @news_updates = T.let(Modules::NewsUpdates.new(self), Modules::NewsUpdates)
    @note_versions = T.let(Modules::NoteVersions.new(self), Modules::NoteVersions)
    @notes = T.let(Modules::Notes.new(self), Modules::Notes)
    @pool_versions = T.let(Modules::PoolVersions.new(self), Modules::PoolVersions)
    @pools = T.let(Modules::Pools.new(self), Modules::Pools)
    @popular = T.let(Modules::Popular.new(self), Modules::Popular)
    @post_approvals = T.let(Modules::PostApprovals.new(self), Modules::PostApprovals)
    @post_deletions = T.let(Modules::PostDeletions.new(self), Modules::PostDeletions)
    @post_disapprovals = T.let(Modules::PostDisapprovals.new(self), Modules::PostDisapprovals)
    @post_events = T.let(Modules::PostEvents.new(self), Modules::PostEvents)
    @post_flags = T.let(Modules::PostFlags.new(self), Modules::PostFlags)
    @post_replacements = T.let(Modules::PostReplacements.new(self), Modules::PostReplacements)
    @post_sets = T.let(Modules::PostSets.new(self), Modules::PostSets)
    @post_versions = T.let(Modules::PostVersions.new(self), Modules::PostVersions)
    @post_votes = T.let(Modules::PostVotes.new(self), Modules::PostVotes)
    @posts = T.let(Modules::Posts.new(self), Modules::Posts)
    @rails_health = T.let(Modules::RailsHealth.new(self), Modules::RailsHealth)
    @related_tags = T.let(Modules::RelatedTags.new(self), Modules::RelatedTags)
    @saved_searches = T.let(Modules::SavedSearches.new(self), Modules::SavedSearches)
    @search_trend_blacklists = T.let(Modules::SearchTrendBlacklists.new(self), Modules::SearchTrendBlacklists)
    @search_trend_hourlies = T.let(Modules::SearchTrendHourlies.new(self), Modules::SearchTrendHourlies)
    @search_trends = T.let(Modules::SearchTrends.new(self), Modules::SearchTrends)
    @sessions = T.let(Modules::Sessions.new(self), Modules::Sessions)
    @staff_automod_dmails = T.let(Modules::StaffAutomodDMails.new(self), Modules::StaffAutomodDMails)
    @staff_dmails = T.let(Modules::StaffDMails.new(self), Modules::StaffDMails)
    @staff_exception_logs = T.let(Modules::StaffExceptionLogs.new(self), Modules::StaffExceptionLogs)
    @staff_files = T.let(Modules::StaffFiles.new(self), Modules::StaffFiles)
    @staff_ip_addrs = T.let(Modules::StaffIpAddrs.new(self), Modules::StaffIpAddrs)
    @staff_notes = T.let(Modules::StaffNotes.new(self), Modules::StaffNotes)
    @staff_reowner = T.let(Modules::StaffReowner.new(self), Modules::StaffReowner)
    @staff_stuck_dnp = T.let(Modules::StaffStuckDnp.new(self), Modules::StaffStuckDnp)
    @staff_user_alts = T.let(Modules::StaffUserAlts.new(self), Modules::StaffUserAlts)
    @staff_user_cleanups = T.let(Modules::StaffUserCleanups.new(self), Modules::StaffUserCleanups)
    @staff_users = T.let(Modules::StaffUsers.new(self), Modules::StaffUsers)
    @staff_vote_trends = T.let(Modules::StaffVoteTrends.new(self), Modules::StaffVoteTrends)
    @staff_wiki_versions = T.let(Modules::StaffWikiVersions.new(self), Modules::StaffWikiVersions)
    @staff_wikis = T.let(Modules::StaffWikis.new(self), Modules::StaffWikis)
    @stats = T.let(Modules::Stats.new(self), Modules::Stats)
    @tag_aliases = T.let(Modules::TagAliases.new(self), Modules::TagAliases)
    @tag_corrections = T.let(Modules::TagCorrections.new(self), Modules::TagCorrections)
    @tag_implications = T.let(Modules::TagImplications.new(self), Modules::TagImplications)
    @tag_subscriptions = T.let(Modules::TagSubscriptions.new(self), Modules::TagSubscriptions)
    @tag_type_versions = T.let(Modules::TagTypeVersions.new(self), Modules::TagTypeVersions)
    @tags = T.let(Modules::Tags.new(self), Modules::Tags)
    @takedowns = T.let(Modules::Takedowns.new(self), Modules::Takedowns)
    @tickets = T.let(Modules::Tickets.new(self), Modules::Tickets)
    @upload_karma_events = T.let(Modules::UploadKarmaEvents.new(self), Modules::UploadKarmaEvents)
    @upload_url_rules = T.let(Modules::UploadUrlRules.new(self), Modules::UploadUrlRules)
    @upload_whitelists = T.let(Modules::UploadWhitelists.new(self), Modules::UploadWhitelists)
    @uploads = T.let(Modules::Uploads.new(self), Modules::Uploads)
    @user_feedbacks = T.let(Modules::UserFeedbacks.new(self), Modules::UserFeedbacks)
    @user_name_change_requests = T.let(Modules::UserNameChangeRequests.new(self), Modules::UserNameChangeRequests)
    @users = T.let(Modules::Users.new(self), Modules::Users)
    @wiki_page_versions = T.let(Modules::WikiPageVersions.new(self), Modules::WikiPageVersions)
    @wiki_pages = T.let(Modules::WikiPages.new(self), Modules::WikiPages)
  end

  sig { returns(String) }
  def inspect
    "#<E621 base_url=#{options.base_url} auth_user=#{options.auth_user.inspect}>"
  end
end
